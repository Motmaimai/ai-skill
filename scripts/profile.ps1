param([Parameter(Mandatory)][string]$Name, [string]$ProfileFile)
. "$PSScriptRoot/common.ps1"
if (!$ProfileFile) { $ProfileFile = Join-Path $Repo 'config/profiles.json' }
$profiles = Read-Json $ProfileFile
$validSkills = @(Get-Skills).Name
$seen = @{}
$effective = @()
while ($Name) {
    if ($seen.ContainsKey($Name)) { throw "Profile inheritance cycle: $Name" }
    $seen[$Name] = $true
    $item = $profiles.PSObject.Properties[$Name]
    if (!$item) { throw "Unknown profile: $Name" }
    $effective = @($item.Value) + $effective
    $parent = $item.Value.PSObject.Properties['extends']
    $Name = ''
    if ($parent) { $Name = $parent.Value }
}
$skills = @($effective | ForEach-Object { $_.skills } | Select-Object -Unique)
foreach ($skill in $skills) { if ($skill -notin $validSkills) { throw "Unknown profile skill: $skill" } }
$checklist = @(foreach ($item in $effective) {
    if ($item.PSObject.Properties['checklist']) { $item.checklist }
})
[pscustomobject]@{ Skills = $skills; Checklist = $checklist } | ConvertTo-Json -Depth 5
