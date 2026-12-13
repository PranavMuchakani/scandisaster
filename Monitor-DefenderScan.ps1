# Monitor-DefenderScan.ps1
# Read-only view of Microsoft Defender protection status and recent scan events.

[CmdletBinding()]
param(
    [ValidateRange(1, 100)]
    [int]$EventCount = 20
)

$ErrorActionPreference = 'Continue'

Write-Host "`n=== Microsoft Defender Protection Status ===" -ForegroundColor Cyan

try {
    Get-MpComputerStatus -ErrorAction Stop |
        Select-Object AntivirusEnabled,
                      RealTimeProtectionEnabled,
                      OnAccessProtectionEnabled,
                      BehaviorMonitorEnabled,
                      AntivirusSignatureVersion,
                      AntivirusSignatureLastUpdated |
        Format-List
}
catch {
    Write-Warning "Could not read Defender status. Try an elevated PowerShell session. Details: $($_.Exception.Message)"
}

Write-Host "`n=== Recent Defender Scan Events ===" -ForegroundColor Cyan
Write-Host 'Event IDs: 1000 = scan started; 1001 = scan completed; 1002 = scan stopped/cancelled.'

try {
    Get-WinEvent -FilterHashtable @{
        LogName = 'Microsoft-Windows-Windows Defender/Operational'
        Id = 1000, 1001, 1002
    } -MaxEvents $EventCount -ErrorAction Stop |
        Select-Object TimeCreated, Id, Message |
        Format-List
}
catch {
    Write-Warning "Could not read Defender Operational events. Details: $($_.Exception.Message)"
}
