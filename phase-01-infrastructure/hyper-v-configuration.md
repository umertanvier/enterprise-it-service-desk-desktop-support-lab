# Hyper-V Configuration

## Project Overview

**Project:** Enterprise IT Service Desk & Desktop Support Operations Lab  
**Organization:** Northstar Professional Services Inc.  
**Environment:** Local Virtualized Lab  
**Hypervisor:** Microsoft Hyper-V  
**Host Operating System:** Windows 11 Pro

## Host Machine Specifications

| Component | Configuration |
|---|---|
| Device | Dell Latitude 7290 |
| Processor | Intel Core i7-8650U |
| CPU | 4 Cores / 8 Threads |
| RAM | 16 GB |
| Operating System | Windows 11 Pro |
| Hypervisor | Microsoft Hyper-V |

## Virtual Network

**Virtual Switch:** Northstar-Lab-Internal  
**Switch Type:** Internal

Host Virtual Ethernet Adapter:

- IP Address: `192.168.100.1`
- Subnet Mask: `255.255.255.0`
- Default Gateway: Not configured

## Virtual Machines

### 1. Northstar-DC01

| Setting | Configuration |
|---|---|
| VM Name | Northstar-DC01 |
| Generation | Generation 2 |
| Operating System | Windows Server 2025 Standard Evaluation (Desktop Experience) |
| Startup Memory | 4096 MB |
| Memory | Dynamic Memory Enabled |
| Virtual Switch | Northstar-Lab-Internal |
| Virtual Disk | Dynamically Expanding |
| Maximum Disk Size | 80 GB |
| IPv4 Address | 192.168.100.10 |
| Subnet Mask | 255.255.255.0 |

**Planned Role:** Active Directory Domain Services and DNS.

### 2. Northstar-Client01

| Setting | Configuration |
|---|---|
| VM Name | Northstar-Client01 |
| Generation | Generation 2 |
| Operating System | Windows 11 Pro |
| Startup Memory | 4096 MB |
| Memory | Dynamic Memory Enabled |
| Virtual Switch | Northstar-Lab-Internal |
| Virtual Disk | Dynamically Expanding |
| Maximum Disk Size | 64 GB |
| TPM | Enabled |
| Secure Boot | Enabled |

**Planned Role:** Employee workstation for desktop support and troubleshooting exercises.

## Hyper-V Features

The following Windows features were enabled on the host:

- Hyper-V Platform
- Hyper-V Management Tools
- Hyper-V Manager

## Lab Design

The lab uses two virtual machines connected through an internal virtual switch.

- Northstar-DC01 will provide centralized directory and DNS services.
- Northstar-Client01 will represent an employee workstation.
- The host machine provides the Hyper-V management environment.

## Implementation Status

- Hyper-V installed and configured.
- Internal virtual switch created.
- Windows Server 2025 installed.
- Windows 11 Pro installed.
- Both virtual machines created successfully.

**Note:** Domain services and client domain joining will be documented in Phase 2.

---

*This is a simulated enterprise IT support environment created for professional learning and portfolio demonstration.*