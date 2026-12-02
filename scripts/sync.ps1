[CmdletBinding()]
param(
    [ValidateSet('All','Codex','Claude')][string]$Platform = 'All',
    [string]$UserRoot,
    [switch]$DryRun,
    [string[]]$Skill,
    [switch]$WithContextMode,
    [switch]$WithRTK
)
& "$PSScriptRoot/manage.ps1" -Action Install @PSBoundParameters
