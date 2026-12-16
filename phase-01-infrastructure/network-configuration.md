# Network Configuration

## Project Overview

**Project:** Enterprise IT Service Desk & Desktop Support Operations Lab  
**Organization:** Northstar Professional Services Inc.  
**Network Environment:** Local Hyper-V Virtual Network

## 1. Network Architecture

The lab uses a dedicated Hyper-V Internal Virtual Switch to enable communication between the Windows host and virtual machines.

| Setting | Configuration |
|---|---|
| Virtual Switch Name | Northstar-Lab-Internal |
| Switch Type | Internal |
| Network Address | 192.168.100.0/24 |
| Subnet Mask | 255.255.255.0 |
| Host Virtual Adapter IP | 192.168.100.1 |

## 2. IP Address Allocation

| Device | IP Address | Subnet Mask | Purpose |
|---|---|---|---|
| Host Machine | 192.168.100.1 | 255.255.255.0 | Hyper-V host communication |
| Northstar-DC01 | 192.168.100.10 | 255.255.255.0 | Planned Domain Controller |
| Northstar-Client01 | DHCP / To be configured | 255.255.255.0 | Employee workstation |

## 3. Network Configuration Details

### Hyper-V Internal Switch

- Created an internal virtual switch named `Northstar-Lab-Internal`.
- Connected both lab virtual machines to this switch.
- Configured the host virtual Ethernet adapter with a static IPv4 address.

### Server Network Settings

**Hostname:** Northstar-DC01

- IPv4 Address: `192.168.100.10`
- Subnet Mask: `255.255.255.0`
- Default Gateway: Not configured
- DNS: To be configured during Active Directory setup.

### Client Network Settings

