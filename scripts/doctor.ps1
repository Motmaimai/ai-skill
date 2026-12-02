param([string]$UserRoot)
. "$PSScriptRoot/common.ps1"
function Report($Level,$Check,$Message) { Write-Host "$Level $Check - $Message" }
$isolated = [bool]$UserRoot
if (!$UserRoot) { $UserRoot = $HOME }
$codex = Join-Path $UserRoot '.codex'
$claude = Join-Path $UserRoot '.claude'
if (!$isolated -and $env:CODEX_HOME) { $codex = $env:CODEX_HOME }
if (!$isolated -and $env:CLAUDE_CONFIG_DIR) { $claude = $env:CLAUDE_CONFIG_DIR }
Report PASS PowerShell $PSVersionTable.PSVersion
$versions = @{}
$gitBash = @()
foreach ($command in 'codex','claude','node','git','rg','rtk','context-mode','serena','uvx') {
    $apps = @(Get-Command $command -CommandType Application,ExternalScript -All -ErrorAction SilentlyContinue)
    if (!$apps.Count) { Report WARN $command 'Missing from PATH. Use native bounded output if optional.'; continue }
    try {
        $output = @(& $apps[0].Source --version)
        if ($LASTEXITCODE -ne 0 -or !$output.Count) { throw 'Version command failed.' }
        $version = $output[0]
        $versions[$command] = $version
        Report PASS $command $version
    } catch { Report WARN $command "Version check: $($_.Exception.Message)" }
    if ($command -eq 'git') { $gitBash += Join-Path (Split-Path (Split-Path $apps[0].Source)) 'bin/bash.exe' }
}
if ($env:CLAUDE_CODE_GIT_BASH_PATH) { $gitBash += $env:CLAUDE_CODE_GIT_BASH_PATH }
if (@($gitBash | Where-Object { Test-Path -LiteralPath $_ -PathType Leaf }).Count) { Report PASS 'Git Bash' 'Found Git for Windows bash.' }
else { Report WARN 'Git Bash' 'Check Git for Windows installation.' }
if ($versions.node -match 'v?(\d+\.\d+\.\d+)' -and [version]$Matches[1] -lt [version]'24.15.0') {
    Report WARN 'Context Mode' 'Node 24.15.0+ required by the reviewed upstream documentation.'
}
if (Test-Path -LiteralPath (Join-Path $codex 'AGENTS.override.md')) {
    Report WARN Codex 'AGENTS.override.md takes precedence over the global toolkit block.'
}
$failed = $false
try { $skills = @(Get-Skills); Report PASS YAML "$($skills.Count) unique portable skills" }
catch { $failed = $true; Report FAIL YAML $_.Exception.Message }

function Check-Skills($Agent, $Root, $ProjectRoot) {
    if (!(Test-Path -LiteralPath $Root)) { Report WARN $Agent 'Global skill directory missing. Preview install.ps1 -DryRun.'; return }
    $entries = @(Get-ChildItem -LiteralPath $Root -Filter SKILL.md -Recurse -File)
    Report PASS $Agent "$($entries.Count) global skill entry points"
    if (Test-Path -LiteralPath $ProjectRoot) { $entries += @(Get-ChildItem -LiteralPath $ProjectRoot -Filter SKILL.md -Recurse -File) }
    $names = foreach ($entry in $entries) {
        $name = Select-String -LiteralPath $entry.FullName -Pattern '^name:\s*([a-z0-9-]+)\s*$' | Select-Object -First 1
        if ($name) { $name.Matches[0].Groups[1].Value }
    }
    foreach ($duplicate in @($names | Group-Object | Where-Object Count -gt 1)) { Report WARN $Agent "Duplicate skill: $($duplicate.Name)" }
}
Check-Skills Codex (Join-Path $UserRoot '.agents/skills') (Join-Path $PWD '.agents/skills')
Check-Skills Claude (Join-Path $claude 'skills') (Join-Path $PWD '.claude/skills')
foreach ($guide in @((Join-Path $codex 'AGENTS.md'), (Join-Path $claude 'CLAUDE.md'))) {
    if (!(Test-Path -LiteralPath $guide -PathType Leaf)) { Report WARN Instructions "Missing $guide"; continue }
    $size = (Get-Item -LiteralPath $guide).Length
    if ($size -ge 32768) { Report WARN Instructions "$size bytes in $guide. Check client instruction limits." }
    else { Report PASS Instructions "$size bytes in $guide" }
}
foreach ($file in @((Join-Path $codex 'config.toml'), (Join-Path $codex 'hooks.json'), (Join-Path $claude 'settings.json'), (Join-Path $claude '.claude.json'), (Join-Path $UserRoot '.claude.json'), (Join-Path $PWD '.mcp.json')) | Select-Object -Unique) {
    if (!(Test-Path -LiteralPath $file -PathType Leaf)) { continue }
    $config = [IO.File]::ReadAllText($file)
    if ($file.EndsWith('.json')) {
        try { [void](ConvertFrom-Json $config) } catch { $failed = $true; Report FAIL Configuration "Invalid JSON: $file"; continue }
    }
    $signals = @('context-mode','rtk','context7','serena','hooks','mcpServers','mcp_servers' | Where-Object { $config -match [regex]::Escape($_) })
    Report PASS Configuration ("{0} | markers: {1}" -f $file, ($signals -join ', '))
    if ($config -match 'context-mode' -and $config -match '\brtk\b') { Report WARN Hooks 'Both integrations appear in one file. Check hook order and duplicate command rewriting.' }
}
if (Test-Path -LiteralPath (Join-Path $UserRoot '.ccgr-ai-skills/pending.json')) {
    $failed = $true
    Report FAIL Installer 'Interrupted transaction. Rerun the intended management command with the same paths.'
}
if ($failed) { exit 1 }
