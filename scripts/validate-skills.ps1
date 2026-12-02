. "$PSScriptRoot/common.ps1"
$skills = @(Get-Skills)
if (!$skills.Count) { throw 'No skills found.' }
Write-Host "PASS: $($skills.Count) unique portable skills."
