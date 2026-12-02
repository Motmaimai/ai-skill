[CmdletBinding()]
param(
    [ValidateSet('All','Codex','Claude')][string]$Platform = 'All',
    [string]$UserRoot,
    [switch]$DryRun,
    [Parameter(Mandatory)][string]$BackupId
)
& "$PSScriptRoot/manage.ps1" -Action Rollback @PSBoundParameters
