# Phase 5 – Networking Support

## Overview

This phase focuses on practical network troubleshooting and connectivity verification within the Northstar Professional Services Inc. simulated IT environment.

The objective was to understand how Windows client computers communicate with domain controllers and how IT support technicians diagnose common network and DNS-related issues.

## Lab Environment

| Component | Configuration |
|---|---|
| Client Computer | NORTH-CLIENT01 |
| Domain Controller | Northstar-DC01 |
| Active Directory Domain | northstar.local |
| Client IPv4 Address | 192.168.100.20 |
| Domain Controller IP | 192.168.100.10 |
| Subnet Mask | 255.255.255.0 |
| DNS Server | 192.168.100.10 |
| Virtual Network | Northstar-Lab-Internal |

## Tasks Completed

### 1. Network Configuration Verification
- Used `ipconfig /all` to inspect network configuration.
- Identified IPv4 address, subnet mask, DNS server and network adapters.
- Verified the client's internal lab network configuration.

### 2. Network Connectivity Testing
- Used the `ping` command to test connectivity with the Domain Controller.
- Successfully received all four response packets.
- Confirmed zero packet loss.

### 3. DNS Resolution Testing
- Used `nslookup` to verify domain name resolution.
- Successfully resolved `northstar.local` to `192.168.100.10`.

### 4. Active Directory DNS Records
- Queried the LDAP service location record using an SRV DNS lookup.
- Verified Active Directory Domain Controller discovery information.

### 5. Network Route Troubleshooting
- Used `tracert` to examine the network route to the Domain Controller.
- Successfully reached the destination through the internal lab network.

### 6. DNS Cache Management
- Used `ipconfig /flushdns` to clear the Windows DNS resolver cache.
- Practiced a common DNS troubleshooting procedure.

## Screenshots and Evidence

All practical evidence is available in the `screenshots/phase-05/` directory.

- `client-ip-configuration.png`
- `domain-controller-ping.png`
- `dns-resolution.png`
- `active-directory-dns-records.png`
- `dns-cache-flush.png`

## Skills Demonstrated

- Windows IP configuration analysis
- Network connectivity troubleshooting
- DNS resolution and verification
- Active Directory DNS SRV records
- Network route diagnostics
- DNS cache management
- Windows command-line networking tools

## Phase Outcome

Successfully completed practical networking verification and troubleshooting exercises using a Windows 11 client and Windows Server Domain Controller in a Hyper-V lab environment.