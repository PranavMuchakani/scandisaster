# Cancel-DefenderScan.ps1
# Requests cancellation of an active Microsoft Defender quick/full scan.
# This does NOT disable Defender real-time protection.

[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

try {
    $platformRoot = Join-Path $env:ProgramData 'Microsoft\Windows Defender\Platform'
    $mpCmd = $null

    if (Test-Path -LiteralPath $platformRoot) {
        $mpCmd = Get-ChildItem -LiteralPath $platformRoot -Filter 'MpCmdRun.exe' -File -Recurse -ErrorAction SilentlyContinue |
            Sort-Object LastWriteTime -Descending |
            Select-Object -First 1
    }

    if (-not $mpCmd) {
        $fallback = Join-Path $env:ProgramFiles 'Windows Defender\MpCmdRun.exe'
        if (Test-Path -LiteralPath $fallback -PathType Leaf) {
            $mpCmd = Get-Item -LiteralPath $fallback
        }
    }

    if (-not $mpCmd) {
        throw 'MpCmdRun.exe was not found. Microsoft Defender may be unavailable or installed in a different location.'
    }

    Write-Host "Using: $($mpCmd.FullName)"
    Write-Host 'Requesting cancellation of an active Defender quick/full scan...'

    & $mpCmd.FullName -Scan -Cancel
    $exitCode = $LASTEXITCODE

    if ($exitCode -eq 0) {
        Write-Host 'The cancellation command completed successfully.' -ForegroundColor Green
        Write-Host 'This does not disable real-time protection.'
    }
    else {
        throw "MpCmdRun.exe returned exit code $exitCode. Check Microsoft-Windows-Windows Defender/Operational events for the result."
    }
}
catch {
    Write-Error $_
    exit 1
}
