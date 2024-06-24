<#
.SYNOPSIS
    Triggers Veeam SureBackup verification job and exports compliance evidence report for NCA/SAMA auditors.
#>
param([string]$SureBackupJobName = "SB-Weekly-AD-SQL-ERP-Verify", [string]$ReportOut = ".\surebackup-audit-report.csv")
Import-Module Veeam.Backup.PowerShell
$job = Get-VSBJob -Name $SureBackupJobName
Start-VSBJob -Job $job
$sessions = Get-VSBSession | Where-Object { $_.JobName -eq $SureBackupJobName } | Select-Object -First 10
$sessions | Select-Object JobName, CreationTime, EndTime, Result, State | Export-Csv -Path $ReportOut -NoTypeInformation -Encoding UTF8
Write-Host "SureBackup audit report saved to $ReportOut" -ForegroundColor Green
