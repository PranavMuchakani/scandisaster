# Windows Defender Scan Utilities

PowerShell helpers for viewing Microsoft Defender protection status, checking recent scan events, and cancelling a manual scan.

> **Safety:** These utilities do not disable Microsoft Defender or turn off real-time protection. Do not terminate `MsMpEng.exe` manually or add broad Defender exclusions to make a scan finish faster.

## Files

- **Cancel-DefenderScan.ps1** — locates Microsoft's `MpCmdRun.exe` and asks it to cancel an active quick or full scan.
- **Monitor-DefenderScan.ps1** — displays selected Defender protection-status fields and recent scan events.

## Requirements

- Windows 10 or Windows 11
- Microsoft Defender Antivirus
- PowerShell

Run PowerShell as Administrator for the best visibility and to perform scan cancellation.

## Usage

From the folder containing the scripts, run:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\Monitor-DefenderScan.ps1
```

To request cancellation of an active scan:

```powershell
.\Cancel-DefenderScan.ps1
```

The cancellation script invokes `MpCmdRun.exe -Scan -Cancel`. This requests cancellation of an active Defender quick/full scan; it does **not** disable real-time protection.

## Understanding the event IDs

The monitor displays these Defender Operational event IDs:

- **1000** — scan started
- **1001** — scan completed
- **1002** — scan stopped or cancelled

The event message contains additional details, including scan type and stop reason when recorded.

## Important limitations

- Cancelling a manual scan does not prove that the computer is malware-free.
- Defender status and event logs are point-in-time diagnostic information, not a complete forensic assessment.
- If you suspect a compromise, review **Windows Security → Virus & threat protection → Protection history** and consider running Microsoft Defender Offline.
- For a severe or persistent compromise, consider backing up personal documents (not programs or scripts) and reinstalling Windows from official Microsoft installation media.

## Incident report

This repository also documents the suspicious OfradrSvc artifact investigated during development: [MALWARE-INCIDENT-REPORT.md](MALWARE-INCIDENT-REPORT.md). The report distinguishes observed indicators and cleanup steps from unverified behavior; it does not include the suspicious binary.

## Disclaimer

Provided as-is for troubleshooting and learning. Review scripts before running them. No guarantee is made that these utilities detect or remove malware.
