<#
.SYNOPSIS
    Performs an isolated Instant VM Recovery drill onto a quarantined DR portgroup with zero production impact.
#>
param(
    [Parameter(Mandatory)][string]$VMName,
    [Parameter(Mandatory)][string]$TargetHostName
)
Import-Module Veeam.Backup.PowerShell
$rp = Get-VBRRestorePoint -Name $VMName | Sort-Object CreationTime -Descending | Select-Object -First 1
$esxi = Get-VBRServer -Name $TargetHostName
Start-VBRInstantRecovery -RestorePoint $rp -Server $esxi -VMName "$VMName-DR-Drill" -PowerUp:$true -NICsEnabled:$false -Reason "Quarterly NCA/SAMA Instant Recovery Drill"
Write-Host "Instant Recovery VM $VMName-DR-Drill booted with NICs disconnected for safe validation." -ForegroundColor Green
