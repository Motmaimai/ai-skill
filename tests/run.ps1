$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
$scripts = Join-Path $repo 'scripts'
$root = Join-Path ([IO.Path]::GetTempPath()) ('ccgr test ' + [guid]::NewGuid().ToString('N'))
function Assert($Condition, $Message) {
    if (!$Condition) { throw $Message }
    Write-Host "PASS $Message"
}
function Expect-Failure([scriptblock]$Run, [string]$Pattern) {
    try { & $Run } catch { if ($_.Exception.Message -like $Pattern) { return }; throw }
    throw "Expected failure matching $Pattern"
}

& "$scripts/validate-skills.ps1"
& "$scripts/install.ps1" -UserRoot $root -DryRun -WithContextMode -WithRTK
Assert (!(Test-Path -LiteralPath $root)) 'Dry run creates no files'
try {
    [void][IO.Directory]::CreateDirectory((Join-Path $root '.codex'))
    [void][IO.Directory]::CreateDirectory((Join-Path $root '.claude/skills/my-existing'))
    $guide = Join-Path $root '.codex/AGENTS.md'
    $mcp = Join-Path $root '.codex/config.toml'
    $other = Join-Path $root '.claude/skills/my-existing/SKILL.md'
    $policy = '# Existing policy ' + [char]0x00E9
    [IO.File]::WriteAllText($guide, $policy, [Text.UTF8Encoding]::new($true))
    $original = [Convert]::ToBase64String([IO.File]::ReadAllBytes($guide))
    [IO.File]::WriteAllText($mcp, '[mcp_servers.user-managed]')
    [IO.File]::WriteAllText($other, '# Other skill')

    $initial = & "$scripts/install.ps1" -UserRoot $root -Platform Codex -Skill project-detection 6>&1 | Out-String
    $beforeInstall = [regex]::Match($initial,'Backup ID: ([a-f0-9]{32})').Groups[1].Value
    $codexSkill = Join-Path $root '.agents/skills/project-detection/SKILL.md'
    $claudeSkill = Join-Path $root '.claude/skills/project-detection/SKILL.md'
    Assert ((Test-Path -LiteralPath $codexSkill) -and !(Test-Path -LiteralPath $claudeSkill)) 'Selective Codex install uses flat discovery'
    $installAgain = & "$scripts/sync.ps1" -UserRoot $root -Platform Codex -Skill project-detection 6>&1 | Out-String
    Assert ($installAgain -match '0 file changes') 'Repeated install is a no-op'
    $backupOutput = & "$scripts/backup.ps1" -UserRoot $root 6>&1 | Out-String
    $backupId = [regex]::Match($backupOutput,'Backup ID: ([a-f0-9]{32})').Groups[1].Value
    [IO.File]::AppendAllText($guide, '# Appended user text')
    & "$scripts/install.ps1" -UserRoot $root -Platform Claude -Skill project-detection
    Assert ((Test-Path -LiteralPath $claudeSkill) -and (Test-Path -LiteralPath $other)) 'Claude discovery preserves an existing skill'
    & "$scripts/rollback.ps1" -UserRoot $root -BackupId $backupId
    Assert ((Test-Path -LiteralPath $codexSkill) -and !(Test-Path -LiteralPath $claudeSkill)) 'Rollback restores checkpoint platforms'
    Assert ([IO.File]::ReadAllText($guide).Contains('# Appended user text')) 'Rollback preserves independent instruction edits'
    $guideBytes = [IO.File]::ReadAllBytes($guide)
    [array]::Resize([ref]$guideBytes, ($guideBytes.Length - '# Appended user text'.Length))
    [IO.File]::WriteAllBytes($guide, $guideBytes)
    & "$scripts/rollback.ps1" -UserRoot $root -BackupId $beforeInstall
    Assert (([Convert]::ToBase64String([IO.File]::ReadAllBytes($guide))) -eq $original) 'Rollback preserves original UTF-8 BOM and bytes'
    Assert ([IO.File]::ReadAllText($mcp) -ceq '[mcp_servers.user-managed]') 'Existing MCP remains byte-preserved'
    [IO.File]::WriteAllText($codexSkill, '# User skill in colliding directory')
    Expect-Failure { & "$scripts/install.ps1" -UserRoot $root -Platform Codex -Skill project-detection } 'Unmanaged skill:*'
    Assert ([IO.File]::ReadAllText($codexSkill) -ceq '# User skill in colliding directory') 'Collision leaves existing skill intact'
    & "$scripts/install.ps1" -UserRoot $root -Platform Claude
    Assert (@(Get-ChildItem -LiteralPath (Join-Path $root '.claude/skills') -Filter SKILL.md -File -Recurse).Count -eq 40) 'All 39 skills installed alongside existing skill'
    $content = [IO.File]::ReadAllBytes($claudeSkill)
    [IO.File]::AppendAllText($claudeSkill, 'user change')
    Expect-Failure { & "$scripts/uninstall.ps1" -UserRoot $root -Platform Claude } 'Managed file changed:*'
    Assert ([IO.File]::ReadAllText($claudeSkill).EndsWith('user change')) 'Modified managed file is protected'
    [IO.File]::WriteAllBytes($claudeSkill, $content)
    & "$scripts/uninstall.ps1" -UserRoot $root -Platform Claude
    & "$scripts/uninstall.ps1" -UserRoot $root -Platform Claude
    Assert ((Test-Path -LiteralPath $other) -and !(Test-Path -LiteralPath $claudeSkill) -and (Test-Path -LiteralPath $codexSkill)) 'Repeated uninstall leaves external files and other platforms intact'
    $profile = & "$scripts/profile.ps1" -Name ecommerce | ConvertFrom-Json
    Assert ('website-seo' -in $profile.Skills -and 'payment-webhook' -in $profile.Skills -and $profile.Checklist.Count -eq 3) 'Profile inheritance resolves skills and checklists'
    [IO.File]::WriteAllText((Join-Path $root 'package.json'), '{"dependencies":{"react":"*","mongodb":"*"}}')
    $stack = & "$scripts/detect-project.ps1" -ProjectRoot $root | ConvertFrom-Json
    Assert ('Dependency: react' -in $stack.Evidence.Signal -and 'Dependency: mongodb' -in $stack.Evidence.Signal) 'Detector reads scoped manifest evidence'

    . "$scripts/common.ps1"
    $stateRoot = Join-Path $root '.ccgr-ai-skills'
    $pendingPath = Join-Path $stateRoot 'pending.json'
    $recoverySkill = Join-Path $root '.agents/skills/recovery/SKILL.md'
    Write-Bytes $recoverySkill (Encode 'Partial installation')
    Write-Json $pendingPath @{
        Binding = ('{0}|{1}' -f (Join-Path $root '.codex'), (Join-Path $root '.claude'))
        State = Read-Bytes (Join-Path $stateRoot 'state.json')
        Changes = @(@{ Agent = 'Codex'; Path = 'recovery/SKILL.md'; Before = $null; After = Read-Bytes $recoverySkill })
    }
    Expect-Failure { & "$scripts/backup.ps1" -UserRoot $root -DryRun } 'Recovery requires*'
    Assert (Test-Path -LiteralPath $recoverySkill) 'Dry run leaves interrupted state untouched'
    & "$scripts/backup.ps1" -UserRoot $root
    Assert (!(Test-Path -LiteralPath $recoverySkill) -and !(Test-Path -LiteralPath $pendingPath)) 'Writable rerun recovers an interrupted transaction'

    $Repo = Join-Path $root 'validation fixture'
    $invalid = Join-Path $Repo 'skills/core/fixture/SKILL.md'
    $valid = "---" + [Environment]::NewLine + 'name: fixture' + [Environment]::NewLine +
        'description: "Test discovery."' + [Environment]::NewLine + '---' + [Environment]::NewLine
    Write-Bytes $invalid (Encode ($valid + '[Link](missing.md)'))
    Expect-Failure { @(Get-Skills) } 'Broken or non-portable link:*'
    Write-Bytes $invalid (Encode $valid)
    Write-Bytes (Join-Path $Repo 'skills/quality/fixture/SKILL.md') (Encode $valid)
    Expect-Failure { @(Get-Skills) } 'Duplicate name or invalid description:*'
    Write-Bytes $invalid (Encode ($valid.Replace('name: fixture', 'name: WRONG')))
    Expect-Failure { @(Get-Skills) } 'Invalid portable frontmatter:*'
    Assert $true 'Validator rejects broken references, duplicate names and invalid frontmatter'
} finally {
    $resolved = [IO.Path]::GetFullPath($root)
    $expected = [IO.Path]::GetFullPath([IO.Path]::GetTempPath()).TrimEnd([IO.Path]::DirectorySeparatorChar)
    if ((Split-Path $resolved -Parent) -eq $expected -and (Split-Path $resolved -Leaf) -match '^ccgr test [a-f0-9]{32}$' -and
        (Test-Path -LiteralPath $resolved)) {
        Remove-Item -LiteralPath $resolved -Recurse -Force
    }
}
