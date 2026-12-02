param(
    [Parameter(Mandatory)][ValidateSet('Install','Uninstall','Backup','Rollback')][string]$Action,
    [ValidateSet('All','Codex','Claude')][string]$Platform = 'All',
    [string]$UserRoot, [string[]]$Skill, [switch]$DryRun,
    [switch]$WithContextMode, [switch]$WithRTK, [string]$BackupId
)
. "$PSScriptRoot/common.ps1"
$isolated = [bool]$UserRoot
if (!$UserRoot) { $UserRoot = $HOME }
$UserRoot = [IO.Path]::GetFullPath($UserRoot)
$codex = Join-Path $UserRoot '.codex'
$claude = Join-Path $UserRoot '.claude'
if (!$isolated -and $env:CODEX_HOME) { $codex = [IO.Path]::GetFullPath($env:CODEX_HOME) }
if (!$isolated -and $env:CLAUDE_CONFIG_DIR) { $claude = [IO.Path]::GetFullPath($env:CLAUDE_CONFIG_DIR) }
$targets = @{
    Codex = @{ Skills = Join-Path $UserRoot '.agents/skills'; Guide = Join-Path $codex 'AGENTS.md'; Source = 'platforms/codex/AGENTS.md' }
    Claude = @{ Skills = Join-Path $claude 'skills'; Guide = Join-Path $claude 'CLAUDE.md'; Source = 'platforms/claude/CLAUDE.md' }
}
$selected = @('Codex','Claude')
if ($Platform -ne 'All') { $selected = @($Platform) }
$stateRoot = Join-Path $UserRoot '.ccgr-ai-skills'
$statePath = Join-Path $stateRoot 'state.json'
$pendingPath = Join-Path $stateRoot 'pending.json'
$binding = "$codex|$claude"
$begin = '<!-- CCGR AI Skills BEGIN -->'
$end = '<!-- CCGR AI Skills END -->'
$config = Read-Json (Join-Path $Repo 'config/toolkit.json')

function Resolve-Entry($Entry) {
    $target = $targets[$Entry.Agent]
    if (!$target) { throw 'Unknown platform in state.' }
    if (!$Entry.Path) { return $target.Guide }
    foreach ($segment in $Entry.Path.Split('/')) {
        if ($segment -notmatch '\A[\w.-]+\z' -or $segment -eq '.' -or $segment.EndsWith('.') -or
            $segment -match '^(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(\.|$)') { throw "Unsafe path: $($Entry.Path)" }
    }
    Join-Path $target.Skills $Entry.Path
}

function Merge-Guide($Actual, $Previous, $Next) {
    $content = Decode $Actual
    $offset = $content.Length
    if ($Previous) {
        $offset = $content.IndexOf($Previous.Data, [StringComparison]::Ordinal)
        if ($offset -lt 0) { throw 'Managed instruction block changed.' }
        $content = $content.Remove($offset, $Previous.Data.Length)
    }
    if ($content.Contains($begin) -or $content.Contains($end)) { throw 'Unexpected managed instruction markers.' }
    if ($Next) {
        if (!$Next.Data) {
            $newline = [Environment]::NewLine
            $prefix = ''
            if ($Previous) { $prefix = [regex]::Match($Previous.Data, '^\s*').Value }
            elseif ($content.Trim([char]0xFEFF).Length) { $prefix = $newline + $newline }
            $budget = $config.outputBudget
            if (($budget.matches -isnot [int] -and $budget.matches -isnot [long]) -or
                ($budget.bytes -isnot [int] -and $budget.bytes -isnot [long]) -or
                $budget.matches -lt 1 -or $budget.bytes -lt 1) {
                throw 'Output budget must contain positive integer matches and bytes.'
            }
            $body = [IO.File]::ReadAllText((Join-Path $Repo $targets[$Next.Agent].Source), $Utf8).TrimEnd()
            $body = $body.Replace('40 results or about 12 KB', "$($budget.matches) results or about $($budget.bytes) bytes")
            $Next.Data = $prefix + $begin + $newline + $body + $newline + $end + $newline
        }
        $Next.Created = $null -eq $Actual
        if ($Previous) { $Next.Created = $Previous.Created }
        if (!$Previous -and $content.Trim([char]0xFEFF).Length -and $Next.Data.StartsWith($begin)) {
            $Next.Data = [Environment]::NewLine + [Environment]::NewLine + $Next.Data
        }
        return Encode ($content.Insert($offset, $Next.Data))
    }
    if (!$content -and $Previous.Created) { return $null }
    Encode $content
}

$mutex = [Threading.Mutex]::new($false, 'CCGR-AI-Skills-Installer')
$locked = $false
try {
    try { $locked = $mutex.WaitOne(0) } catch [Threading.AbandonedMutexException] { $locked = $true }
    if (!$locked) { throw 'Another installer operation is active.' }
    $pending = Read-Json $pendingPath
    if ($pending) {
        if ($DryRun -or $pending.Binding -ine $binding) { throw 'Recovery requires a writable run with the original agent homes.' }
        foreach ($change in $pending.Changes) {
            $actual = Read-Bytes (Resolve-Entry $change)
            if ($actual -cne $change.Before -and $actual -cne $change.After) { throw "Recovery conflict at $(Resolve-Entry $change)" }
        }
        foreach ($change in $pending.Changes) { Write-Bytes (Resolve-Entry $change) $change.Before }
        Write-Bytes $statePath $pending.State
        Write-Bytes $pendingPath $null
    }
    $state = Read-Json $statePath
    if ($state -and $state.Binding -ine $binding) { throw 'Restore the original agent home paths.' }
    $current = @{}
    if ($state) {
        foreach ($entry in $state.Entries) { $current["$($entry.Agent):$($entry.Path)"] = $entry }
    }
    $desired = $current.Clone()
    if ($Action -in @('Uninstall','Rollback')) {
        foreach ($key in @($current.Keys)) {
            if ($current[$key].Agent -in $selected) { $desired.Remove($key) }
        }
    }
    if ($Action -eq 'Rollback') {
        if ($BackupId -notmatch '\A[0-9a-f]{32}\z') { throw 'Invalid backup ID.' }
        $backup = Read-Json (Join-Path $stateRoot "backups/$BackupId.json")
        if (!$backup -or $backup.Binding -ine $binding) { throw 'Backup missing or bound to another agent home.' }
        foreach ($entry in $backup.Entries) {
            if ($entry.Agent -in $selected) { $desired["$($entry.Agent):$($entry.Path)"] = $entry }
        }
    }
    if ($Action -eq 'Install') {
        $skills = @(Get-Skills)
        if (!$skills.Count) { throw 'No source skills found.' }
        foreach ($name in $Skill) { if ($name -notin $skills.Name) { throw "Unknown skill: $name" } }
        if (!$Skill) {
            foreach ($key in @($current.Keys)) {
                if ($current[$key].Agent -in $selected -and $current[$key].Path) { $desired.Remove($key) }
            }
        }
        foreach ($agent in $selected) {
            foreach ($folder in $skills) {
                if ($Skill -and $folder.Name -notin $Skill) { continue }
                $prefix = '{0}:{1}/' -f $agent, $folder.Name
                $owned = @($current.Keys | Where-Object { $_.StartsWith($prefix) })
                $destination = Join-Path $targets[$agent].Skills $folder.Name
                Assert-SafePath $destination
                if ((Test-Path -LiteralPath $destination) -and !$owned.Count -and
                    (!(Test-Path -LiteralPath $destination -PathType Container) -or
                    @(Get-ChildItem -LiteralPath $destination -Force).Count)) { throw "Unmanaged skill: $destination" }
                foreach ($key in $owned) { $desired.Remove($key) }
                foreach ($file in Get-ChildItem -LiteralPath $folder.FullName -File -Recurse -Force) {
                    $relative = $folder.Name + '/' + $file.FullName.Substring($folder.FullName.Length + 1).Replace('\','/')
                    $desired[('{0}:{1}' -f $agent,$relative)] = @{ Agent = $agent; Path = $relative; Data = Read-Bytes $file.FullName }
                }
            }
            $desired[($agent + ':')] = @{ Agent = $agent; Path = ''; Data = ''; Created = $false }
        }
        $options = $config.integrations
        foreach ($option in $options.PSObject.Properties) {
            if ($option.Value -or ($option.Name -eq 'context-mode' -and $WithContextMode) -or ($option.Name -eq 'rtk' -and $WithRTK)) {
                Write-Host "Optional setup: integrations/$($option.Name)/README.md"
            }
        }
    }
    $changes = @(
        foreach ($key in @(@($current.Keys) + @($desired.Keys) | Sort-Object -Unique)) {
            $old = $current[$key]
            $new = $desired[$key]
            $entry = $old
            if (!$entry) { $entry = $new }
            if ($entry.Agent -notin $selected) { continue }
            $path = Resolve-Entry $entry
            $actual = Read-Bytes $path
            $after = $null
            if (!$entry.Path) { $after = Merge-Guide $actual $old $new }
            else {
                if ($old -and $actual -cne $old.Data) { throw "Managed file changed: $path" }
                if (!$old -and $null -ne $actual) { throw "Unmanaged file collision: $path" }
                if ($new) { $after = $new.Data }
            }
            if ($actual -cne $after) { @{ Agent = $entry.Agent; Path = $entry.Path; Before = $actual; After = $after } }
        }
    )
    Write-Host "$Action ($Platform): $($changes.Count) file changes"
    if ($DryRun) {
        foreach ($change in $changes) { Write-Host "  $(Resolve-Entry $change)" }
        return
    }
    if ($Action -ne 'Backup' -and !$changes.Count) { return }
    $id = [guid]::NewGuid().ToString('N')
    Write-Json (Join-Path $stateRoot "backups/$id.json") @{ Binding = $binding; Entries = @($current.Values) }
    Write-Host "Backup ID: $id"
    if ($Action -eq 'Backup') { return }
    Write-Json $pendingPath @{ Binding = $binding; State = Read-Bytes $statePath; Changes = $changes }
    foreach ($change in $changes) {
        $path = Resolve-Entry $change
        if ((Read-Bytes $path) -cne $change.Before) { throw "Concurrent file change: $path" }
        Write-Bytes $path $change.After
    }
    Write-Json $statePath @{ Binding = $binding; Entries = @($desired.Values) }
    Write-Bytes $pendingPath $null
} finally {
    if ($locked) { $mutex.ReleaseMutex() }
    $mutex.Dispose()
}
