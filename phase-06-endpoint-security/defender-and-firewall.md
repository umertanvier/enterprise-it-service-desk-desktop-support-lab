# Microsoft Defender and Windows Firewall

## Environment

- Device: Northstar-DC01
- Operating System: Windows Server 2025
- Domain: northstar.local

## Microsoft Defender Antivirus

### Real-Time Protection

Opened Windows Security → Virus & threat protection → Manage settings.

**Observed result:** Real-time protection was ON.

### Full Antivirus Scan

Selected Scan options → Full scan and started the scan.

**Observed result:** The full scan completed. No specific threat count or scan duration was recorded.

## Windows Defender Firewall

Opened Windows Defender Firewall and reviewed the firewall configuration for the available network profiles:

- Domain
- Private
- Public

The profile settings were inspected without changing the configuration.

**Evidence:** `windows-defender-firewall-profiles.png`

## Security Configuration Notes

- Defender real-time protection was enabled.
- A full antivirus scan was completed.
- Firewall profile configuration was reviewed.
- No firewall settings were changed during this review.

## Evidence

- `defender-real-time-protection.png`
- `defender-full-scan-results.png`
- `windows-defender-firewall-profiles.png`

## Result

Microsoft Defender Antivirus and Windows Defender Firewall settings were reviewed as part of the Phase 6 endpoint security assessment.