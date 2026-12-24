# Phase 8 – PowerShell Automation

## Project Overview

This phase focuses on using PowerShell to automate common IT support, system monitoring, and network troubleshooting tasks for Northstar Professional Services Inc.

The objective is to reduce repetitive manual work, collect system information, identify potential performance issues, and generate text-based diagnostic reports.

## Lab Environment

- Organization: Northstar Professional Services Inc.
- Host Computer: UMER
- Operating System: Windows 11 Pro
- Processor: Intel Core i7-8650U
- Memory: 16 GB RAM
- Domain Controller: Northstar-DC01
- Domain: northstar.local
- Domain Controller IP: 192.168.100.10
- PowerShell: Windows PowerShell

## Automation Scripts

### 1. Client System Health Report

**Script:** `Get-ClientSystemHealth.ps1`

Collects system information, including:

- Computer name and domain
- Manufacturer and hardware model
- Windows operating system and version
- Last system boot time
- Total installed RAM
- Processor information
- C: drive total and free space

**Output:** `Client-System-Health-Report.txt`

**Execution Environment:** Windows 11 Host PC (UMER).

### 2. Northstar Network Diagnostics

**Script:** `Test-NorthstarNetwork.ps1`

Automates basic network connectivity checks:

- Identifies the lab network adapter.
- Checks DNS resolution for northstar.local.
- Tests connectivity to the Domain Controller.
- Checks TCP ports 53, 88, 389, and 445.

**Output:** `Northstar-Network-Diagnostics.txt`

**Execution Environment:** Windows 11 Host PC (UMER).

### 3. System Performance Audit

**Script:** `Get-SystemPerformanceAudit.ps1`

Collects system performance information to assist with slow-computer investigations.

- Operating system and last boot time
- CPU information
- Total, used, and available RAM
- Number of startup applications
- Top 10 memory-consuming processes

**Output:** `System-Performance-Audit.txt`

**Execution Environment:** Windows 11 Host PC (UMER).

## Tools and Technologies

- Windows PowerShell
- PowerShell CIM commands
- Windows networking utilities
- Test-NetConnection
- Resolve-DnsName
- Windows process and startup information

## Evidence Screenshots

Screenshots documenting successful script execution are stored in the `screenshots` directory.

- `host-system-health-report.png`
- `northstar-network-diagnostics.png`
- `system-performance-audit.png`

## Results and Learning Outcomes

Through this phase, the following practical skills were developed:

- Automating repetitive IT support tasks using PowerShell.
- Collecting hardware and operating system information.
- Performing basic network and DNS diagnostics.
- Testing connectivity to Active Directory infrastructure.
- Monitoring RAM usage and identifying resource-intensive processes.
- Generating automated text-based reports.
- Organizing scripts and evidence for IT documentation.

## Repository Structure

```text
phase-08-powershell/
│
├── scripts/
│   ├── Get-ClientSystemHealth.ps1
│   ├── Test-NorthstarNetwork.ps1
│   └── Get-SystemPerformanceAudit.ps1
│
├── screenshots/
│   ├── host-system-health-report.png
│   ├── northstar-network-diagnostics.png
│   └── system-performance-audit.png
│
├── README.md
└── script-documentation.md
```

## Project Status

**Phase 8 – PowerShell Automation: Practical Tasks Completed**

Documentation and repository preparation are in progress.