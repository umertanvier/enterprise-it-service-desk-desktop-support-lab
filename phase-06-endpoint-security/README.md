# Phase 6 – Endpoint Security

## Overview

This phase reviews built-in Windows security controls in the Northstar lab environment.

All practical checks were performed on **Northstar-DC01**, running Windows Server 2025.

## Tasks Completed

| Task | Observed Result |
|---|---|
| Windows Security dashboard | Security dashboard displayed healthy status indicators. |
| Defender real-time protection | ON |
| Microsoft Defender full scan | Completed |
| Windows Defender Firewall | Domain, Private and Public profiles reviewed |
| User Account Control | Default notification level selected (second from bottom) |
| Windows Update | Update status could not be verified from the available settings view |
| BitLocker | C: drive encryption OFF |

## Evidence

Screenshots are stored in `screenshots/phase-06/`.

- `windows-security-all-protections-healthy.png`
- `defender-real-time-protection.png`
- `windows-full-scan.png`
- `windows-defender-firewall-profiles.png`
- `bitlocker-drive-status.png`

## Environment Note

The Windows 11 client VM was unavailable for login during this phase. All checks were therefore performed on the Windows Server 2025 domain controller, Northstar-DC01.

## Outcome

Reviewed Windows Security, Defender antivirus protection, firewall profiles, UAC configuration, Windows Update visibility and BitLocker status.