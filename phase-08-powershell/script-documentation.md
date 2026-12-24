# Phase 8 – PowerShell Script Documentation

## 1. Get-ClientSystemHealth.ps1

### Purpose
Automates the collection of basic computer health and hardware information to support routine IT system assessments.

### PowerShell Commands and Functions
- `Get-CimInstance Win32_ComputerSystem` – Retrieves computer hardware and system information.
- `Get-CimInstance Win32_OperatingSystem` – Retrieves operating system details and boot time.
- `Get-CimInstance Win32_Processor` – Retrieves processor information.
- `Get-CimInstance Win32_LogicalDisk` – Retrieves local disk capacity and free space.
- `Out-File` – Saves the generated report to a text file.

### Information Collected
- Computer name and domain
- Manufacturer and model
- Operating system and version
- Last boot time
- Installed RAM
- Processor information
- C: drive total and free space

### Execution Details
- Execution Computer: UMER
- Operating System: Windows 11 Pro
- Report Location: `C:\Northstar-Reports\Client-System-Health-Report.txt`

### Result
The script executed successfully and generated a system health report containing hardware, operating system, memory, and storage information.

---

## 2. Test-NorthstarNetwork.ps1

### Purpose
Automates basic network diagnostics to assess connectivity between the host computer and the Northstar Domain Controller.

### PowerShell Commands and Functions
- `Get-NetIPConfiguration` – Retrieves network adapter configuration.
- `Resolve-DnsName` – Tests DNS name resolution.
- `Test-NetConnection` – Tests TCP connectivity to specific ports.
- `PSCustomObject` – Organizes diagnostic results.
- `Out-File` – Saves the diagnostic report.

### Diagnostic Checks
- Lab network adapter detection
- Lab IP configuration
- Domain Controller connectivity
- DNS resolution for `northstar.local`
- TCP port connectivity:

| Port | Service | Result |
|---|---|---|
| 53 | DNS | Open |
| 88 | Kerberos | Open |
| 389 | LDAP | Open |
| 445 | SMB | Open |

### Execution Details
- Execution Computer: UMER
- Domain Controller: Northstar-DC01
- Domain Controller IP: `192.168.100.10`
- Domain: `northstar.local`
- Report Location: `C:\Northstar-Reports\Northstar-Network-Diagnostics.txt`

### Result
The script successfully detected the lab network adapter, resolved the Northstar domain name, and confirmed TCP connectivity to all four tested Domain Controller ports.

---

## 3. Get-SystemPerformanceAudit.ps1

### Purpose
Automates system performance information collection to help identify potential resource usage issues during desktop support investigations.

### PowerShell Commands and Functions
- `Get-CimInstance` – Retrieves operating system, processor, and memory information.
- `Get-CimInstance Win32_StartupCommand` – Retrieves startup application information.
- `Get-Process` – Retrieves running process information.
- `Sort-Object` – Sorts processes by memory consumption.
- `Select-Object` – Selects the top 10 memory-consuming processes.
- `Format-List` and `Format-Table` – Organizes report output.
- `Out-File` – Exports the report to a text file.

### Information Collected
- Computer name and audit date
- Operating system
- Last boot time
- Processor information
- Total, used, and free RAM
- Startup application count
- Top 10 memory-consuming processes

### Execution Details
- Execution Computer: UMER
- Operating System: Windows 11 Pro
- Total RAM: 15.88 GB
- Used RAM: 12.94 GB
- Free RAM: 2.94 GB
- Startup Applications: 14
- Report Location: `C:\Northstar-Reports\System-Performance-Audit.txt`

### Result
The script executed successfully and generated a performance audit report. Memory usage and resource-intensive processes were identified for further IT support assessment.

---

## 4. Overall Phase Outcomes

The three PowerShell automation scripts demonstrated practical IT support automation capabilities.

Key outcomes:

1. Automated system health reporting.
2. Basic DNS and network connectivity diagnostics.
3. Domain Controller service port testing.
4. System memory and process monitoring.
5. Automated text report generation.
6. Improved documentation and repeatable troubleshooting procedures.

## 5. Execution and Safety Notes

- All three scripts were executed on the Windows 11 Host PC named `UMER`.
- Network diagnostics targeted the Northstar Domain Controller at `192.168.100.10`.
- Scripts collected diagnostic information and generated reports.
- No user accounts, domain configurations, or system security settings were modified.

**Phase 8 Practical Automation: Completed**