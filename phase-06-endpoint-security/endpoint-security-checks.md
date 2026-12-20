# Phase 6 – Endpoint Security

## Overview

This phase focuses on reviewing Windows endpoint security settings and verifying built-in security protections in the Northstar lab environment.

All practical checks in this phase were performed on **Northstar-DC01**, running Windows Server 2025.

## Objectives

- Review the Windows Security dashboard.
- Verify Microsoft Defender real-time protection.
- Perform a Microsoft Defender full scan.
- Review Windows Defender Firewall profiles.
- Verify User Account Control (UAC) configuration.
- Review BitLocker drive encryption status.

## Tasks Completed

| Task | Result |
|---|---|
| Windows Security dashboard | Security dashboard reviewed; protections displayed healthy status. |
| Defender real-time protection | Enabled. |
| Microsoft Defender full scan | Full scan completed. |
| Windows Defender Firewall | Domain, Private and Public profiles reviewed. |
| User Account Control | Default notification level selected (second level from bottom). |
| Windows Update | Update status could not be verified from the available settings view. |
| BitLocker | C: drive encryption is Off. |

## Evidence

Screenshots are stored in `screenshots/phase-06/`.

- `windows-security-all-protections-healthy.png`
- `defender-real-time-protection.png`
- `defender-full-scan-results.png`
- `windows-defender-firewall-profiles.png`
- `user-account-control-settings.png`
- `bitlocker-drive-status.png` (if captured)

## Environment Note

The Windows 11 client VM was unavailable for login during this phase. Therefore, the security checks were performed on the Windows Server 2025 domain controller, Northstar-DC01.

This phase documents the actual lab configuration and observed results rather than claiming that the checks were performed on a Windows 11 endpoint.

## Outcome

Completed a practical review of built-in Windows security controls, antivirus protection, firewall configuration, UAC and drive encryption status.