Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'
$Repo = Split-Path -Parent $PSScriptRoot
$Utf8 = [Text.UTF8Encoding]::new($false, $true)

function Get-Skills {
    $names = @{}
    foreach ($group in Get-ChildItem -LiteralPath (Join-Path $Repo 'skills') -Directory) {
        foreach ($skill in Get-ChildItem -LiteralPath $group.FullName -Directory) {
            $entry = Join-Path $skill.FullName 'SKILL.md'
            $body = [IO.File]::ReadAllText($entry, $Utf8)
            $header = [regex]::Match($body, '\A---\r?\nname: ([a-z0-9]+(?:-[a-z0-9]+)*)\r?\ndescription: ("[^\r\n]+")\r?\n---\r?\n')
            if (!$header.Success -or $header.Groups[1].Value -cne $skill.Name -or $skill.Name.Length -gt 64) {
                throw "Invalid portable frontmatter: $entry"
            }
            $description = (ConvertFrom-Json ('{"value":' + $header.Groups[2].Value + '}')).value
            if (!$description.Trim() -or $description.Length -gt 1024 -or $names.ContainsKey($skill.Name)) {
                throw "Duplicate name or invalid description: $entry"
            }
            $names[$skill.Name] = $true
            foreach ($link in [regex]::Matches($body, '\[[^]]+\]\(([^)\s]+)\)')) {
                $target = $link.Groups[1].Value.Split('#')[0]
                if (!$target -or $target -match '^https?://') { continue }
                $path = [IO.Path]::GetFullPath((Join-Path $skill.FullName $target))
                if (!$path.StartsWith($skill.FullName + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase) -or
                    !(Test-Path -LiteralPath $path)) { throw "Broken or non-portable link: $entry -> $target" }
            }
            $skill
        }
    }
}

function Assert-SafePath([string]$Path) {
    for ($part = [IO.Path]::GetFullPath($Path); $part; $part = [IO.Path]::GetDirectoryName($part)) {
        if ((Test-Path -LiteralPath $part) -and ((Get-Item -LiteralPath $part -Force).Attributes -band [IO.FileAttributes]::ReparsePoint)) {
            throw "Reparse point: $part"
        }
    }
}

function Read-Bytes([string]$Path) {
    Assert-SafePath $Path
    if ([IO.File]::Exists($Path)) { return [Convert]::ToBase64String([IO.File]::ReadAllBytes($Path)) }
    if (Test-Path -LiteralPath $Path) { throw "Expected a file: $Path" }
    return $null
}

function Write-Bytes([string]$Path, $Data) {
    Assert-SafePath $Path
    if ($null -eq $Data) { [IO.File]::Delete($Path); return }
    $parent = Split-Path -Parent $Path
    [void][IO.Directory]::CreateDirectory($parent)
    $temp = Join-Path $parent ([guid]::NewGuid().ToString() + '.tmp')
    try {
        [IO.File]::WriteAllBytes($temp, [Convert]::FromBase64String($Data))
        if ([IO.File]::Exists($Path)) { [IO.File]::Replace($temp, $Path, [NullString]::Value) }
        else { [IO.File]::Move($temp, $Path) }
    } finally { [IO.File]::Delete($temp) }
}

function Encode([string]$Text) { [Convert]::ToBase64String($Utf8.GetBytes($Text)) }
function Decode([string]$Data) { $Utf8.GetString([Convert]::FromBase64String($Data)) }
function Read-Json([string]$Path) {
    $data = Read-Bytes $Path
    if ($null -ne $data) { ConvertFrom-Json (Decode $data) }
}
function Write-Json([string]$Path, $Data) {
    Write-Bytes $Path (Encode (ConvertTo-Json -InputObject $Data -Depth 12))
}
