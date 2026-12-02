[CmdletBinding()]
param(
    [ValidateSet('All','Codex','Claude')][string]$Platform = 'All',
    [string]$UserRoot,
    [switch]$DryRun
)
& "$PSScriptRoot/manage.ps1" -Action Uninstall @PSBoundParameters
