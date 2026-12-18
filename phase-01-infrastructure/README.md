
# Phase 1 – Virtual Infrastructure Setup

## Overview

Built the foundation of the Northstar Professional Services Inc. IT Support Lab using Microsoft Hyper-V.

The lab consists of two virtual machines connected through an isolated internal virtual network.

## Host Environment

- Host Device: Dell Latitude 7290
- Operating System: Windows 11 Pro
- Processor: Intel Core i7-8650U
- RAM: 16 GB
- Virtualization Platform: Microsoft Hyper-V

## Virtual Machines

### 1. Northstar-DC01

- Operating System: Windows Server 2025 Standard Evaluation
- Generation: 2
- Startup Memory: 4 GB
- Virtual Disk: Dynamic, maximum 80 GB
- Network: Northstar-Lab-Internal
- Static IP: 192.168.100.10

### 2. Northstar-Client01

- Operating System: Windows 11 Pro
- Generation: 2
- Startup Memory: 4 GB
- Virtual Disk: Dynamic, maximum 64 GB
- Network: Northstar-Lab-Internal
- Static IP: 192.168.100.20
- TPM 2.0: Enabled
- Secure Boot: Enabled

## Network Configuration

| Component | IP Address |
|---|---|
| Host Virtual Adapter | 192.168.100.1 |
| Northstar-DC01 | 192.168.100.10 |
| Northstar-Client01 | 192.168.100.20 |

**Subnet Mask:** 255.255.255.0

**Virtual Switch:** Northstar-Lab-Internal

**Network Type:** Hyper-V Internal Virtual Switch

## Tasks Completed

- Enabled Hyper-V on Windows 11 Pro.
- Created an internal virtual switch.
- Created the Windows Server 2025 virtual machine.
- Installed and updated Windows Server.
- Configured server hostname and static IP.
- Created the Windows 11 Pro client virtual machine.
- Enabled Secure Boot and virtual TPM.
- Installed Windows 11 Pro.
- Configured client networking.

## Screenshots

Infrastructure evidence is available in:

`screenshots/phase-01/`

## Outcome

Successfully established a two-machine virtual lab environment, providing the foundation for Active Directory, desktop support, networking, endpoint security, and service desk exercises.
