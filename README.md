# Enterprise IT Service Desk & Desktop Support Operations Lab

A hands-on IT support lab that simulates the IT environment of a 50-employee company. It covers Windows Server, Active Directory, Windows 11, GLPI, networking, endpoint security and PowerShell.

## Project Overview

This independent project demonstrates practical skills for **IT Support**, **Desktop Support** and **Junior Systems Administrator** roles.

The lab is built around a fictional company, Northstar Professional Services Inc. It follows the work of an IT team from setting up the environment to supporting users, checking security, automating tasks and writing documentation.

## Highlights

- Built a Windows Server 2025 and Windows 11 Pro environment in Hyper-V.
- Created the `northstar.local` Active Directory domain and joined a workstation to it.
- Organized users with Organizational Units and security groups.
- Configured password and account lockout policies through Group Policy.
- Set up a GLPI service desk and took a ticket from creation to closure.
- Tested IP settings, connectivity, DNS and Active Directory service records.
- Reviewed Microsoft Defender, firewall and BitLocker settings.
- Wrote three PowerShell scripts for system and network diagnostics.
- Created knowledge base articles, SOPs and case studies.

## Architecture

```mermaid
flowchart TB
    subgraph HOST["Physical host: UMER (Windows 11 Pro)"]
        GLPI["GLPI 12.0.3 service desk<br/>XAMPP: Apache, PHP, MySQL/MariaDB"]
        PS["PowerShell diagnostic scripts"]
        subgraph HV["Microsoft Hyper-V"]
            SW["Internal virtual switch<br/>Northstar-Lab-Internal<br/>192.168.100.0/24"]
            DC["Northstar-DC01<br/>Windows Server 2025<br/>AD DS and DNS<br/>192.168.100.10"]
            CL["Northstar-Client01<br/>Windows 11 Pro<br/>Domain workstation<br/>192.168.100.20"]
        end
    end
    DC --- SW
    CL --- SW
    PS -->|"via host adapter 192.168.100.1"| SW
```

See [Lab Architecture](architecture/README.md) and [Network Design](architecture/network-design.md) for details.

## Lab Environment

| Component | Configuration |
|---|---|
| Virtualization | Microsoft Hyper-V |
| Server VM | Northstar-DC01, Windows Server 2025 |
| Client VM | Northstar-Client01, Windows 11 Pro |
| Domain | `northstar.local` |
| Service desk | GLPI 12.0.3 on XAMPP |
| Virtual network | Northstar-Lab-Internal |
| Lab network | 192.168.100.0/24 |
| Company scenario | Northstar Professional Services Inc., about 50 employees |

## Project Phases

| Phase | Area | What it covers | Status |
|---|---|---|---|
| 01 | [Virtual Infrastructure Setup](phase-01-infrastructure/README.md) | Hyper-V, virtual machines and networking | Completed |
| 02 | [Active Directory & User Management](phase-02-active-directory/README.md) | Domain, OUs, users, groups and Group Policy | Completed |
| 03 | [IT Service Desk & Ticket Management](phase-03-service-desk/README.md) | GLPI, support groups, tickets and assets | Completed |
| 04 | [Windows Desktop Support](phase-04-desktop-support/README.md) | Software, printing and Windows maintenance | Completed |
| 05 | [Network Troubleshooting](phase-05-networking/README.md) | IP settings, connectivity and DNS | Completed |
| 06 | [Endpoint Security](phase-06-endpoint-security/README.md) | Defender, firewall, UAC and BitLocker review | Completed |
| 07 | [Practical Support Scenarios](phase-07-support-tickets/README.md) | Common user issues and service desk workflow | Completed |
| 08 | [PowerShell Automation](phase-08-powershell/README.md) | System, performance and network reports | Completed |
| 09 | [Knowledge Base & SOPs](phase-09-knowledge-base/README.md) | Support articles, onboarding and offboarding | Completed |
| 10 | [Final Project Showcase](phase-10-final-showcase/README.md) | Case studies and project summary | Completed |

## Key Screenshots

### Hyper-V virtual machines

![Northstar server and client virtual machines in Hyper-V Manager](screenshots/phase-01/hyper-v-virtual-machines.png)

### Active Directory domain

![Get-ADDomain output for northstar.local](screenshots/phase-02/active-directory-domain-created.png)

### GLPI ticket closed

![Closed ticket for a slow computer in GLPI](screenshots/phase-03/ticket-01-closed.png)

### Network diagnostics with PowerShell

![PowerShell report showing DNS and port test results](screenshots/phase-08/northstar-network-diagnostics.png)

More evidence is available in the [screenshots](screenshots) folder.

## Skills Demonstrated

| Area | Skills |
|---|---|
| Service desk | Ticket handling, assignment, resolution notes and asset records |
| Desktop support | Windows 11 troubleshooting, software and printing support |
| Systems administration | Windows Server, Active Directory, Group Policy and Hyper-V |
| Networking | TCP/IP, DNS, SRV records and port testing |
| Endpoint security | Defender, firewall, UAC and BitLocker checks |
| Automation | PowerShell scripting and text reports |
| Documentation | Knowledge base articles, SOPs and case studies |

## Repository Structure

```text
enterprise-it-service-desk-desktop-support-lab/
├── architecture/                 System and network design
├── documentation/                Lab guide and project roadmap
├── phase-01-infrastructure/
├── phase-02-active-directory/
├── phase-03-service-desk/
├── phase-04-desktop-support/
├── phase-05-networking/
├── phase-06-endpoint-security/
├── phase-07-support-tickets/
├── phase-08-powershell/
├── phase-09-knowledge-base/
├── phase-10-final-showcase/
├── screenshots/                  Evidence grouped by phase
└── README.md
```

## Project Documentation

| Document | Purpose |
|---|---|
| [Documentation Index](documentation/README.md) | Find any topic in the project |
| [Lab Environment](documentation/lab-environment.md) | Specifications, setup steps and health checks |
| [Project Roadmap](documentation/project-roadmap.md) | Goals, phases and next stage |
| [Case Studies and Summary](phase-10-final-showcase/README.md) | Final project showcase |

**Short on time?** Start with [Active Directory](phase-02-active-directory/README.md), [Service Desk](phase-03-service-desk/README.md) and [PowerShell Automation](phase-08-powershell/README.md).

## Disclaimer

This is an independent educational project. Northstar Professional Services Inc., its employees and its support scenarios are fictional. All work was performed in a self-managed lab environment.

## Author

**GitHub:** [umertanvier](https://github.com/umertanvier)
