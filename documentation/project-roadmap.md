# Project Roadmap

This roadmap explains the goals of the Northstar IT Support Lab, how its 10 phases build on each other, and where the project goes next.

## Project Goal

Build a small enterprise IT environment and use it to practice the daily work of IT Support, Desktop Support and Junior Systems Administration roles.

The project follows a simple path:

**Build → Manage → Support → Secure → Automate → Document**

## Objectives

- Build a Windows domain environment using Hyper-V.
- Manage users, groups, computers and security policies.
- Record and resolve incidents in a service desk system.
- Troubleshoot Windows, network and DNS issues.
- Review endpoint security settings.
- Use PowerShell to collect diagnostic information.
- Write clear support articles and procedures.

## Project Phases

| Phase | Area | Main deliverable |
|---|---|---|
| 1 | [Virtual Infrastructure](../phase-01-infrastructure/README.md) | Hyper-V lab with a server, a client and an internal network |
| 2 | [Active Directory](../phase-02-active-directory/README.md) | `northstar.local` domain with OUs, users, groups and account policies |
| 3 | [Service Desk](../phase-03-service-desk/README.md) | GLPI with departments, support groups, a ticket and an asset record |
| 4 | [Desktop Support](../phase-04-desktop-support/README.md) | Software, printing and Windows maintenance tasks |
| 5 | [Networking](../phase-05-networking/README.md) | IP, connectivity and DNS tests |
| 6 | [Endpoint Security](../phase-06-endpoint-security/README.md) | Review of Defender, firewall, UAC and BitLocker settings |
| 7 | [Support Scenarios](../phase-07-support-tickets/README.md) | Common support scenarios and a service desk workflow |
| 8 | [PowerShell Automation](../phase-08-powershell/README.md) | Three diagnostic and reporting scripts |
| 9 | [Knowledge Base](../phase-09-knowledge-base/README.md) | Two support articles and two SOPs |
| 10 | [Final Showcase](../phase-10-final-showcase/README.md) | Case studies and project summary |

## How the Phases Connect

| Stage | Phases | Purpose |
|---|---|---|
| Build | 1 to 3 | Create the infrastructure, domain and service desk |
| Support | 4 to 7 | Practice troubleshooting, security checks and incident handling |
| Improve | 8 and 9 | Automate checks and standardize procedures |
| Present | 10 | Summarize the work for reviewers |

## Skills by Job Role

| Role | Related skills | Phases |
|---|---|---|
| IT Support / Service Desk | Tickets, user support, documentation | 3, 7, 9 |
| Desktop Support | Windows tools, software, printing, performance | 4, 6, 8 |
| Junior Systems Administrator | Hyper-V, Active Directory, Group Policy, DNS, PowerShell | 1, 2, 5, 8 |

## Next Stage

The next stage expands the lab toward a full small-business environment.

| Priority | Initiative | Goal | Skills |
|---|---|---|---|
| 1 | More GLPI tickets | Cover lockouts, password resets, access requests and software requests | Incident and request management |
| 2 | File server | Provide department folders using share and NTFS permissions | Access control |
| 3 | Bulk user creation | Create the full 50-user company from a CSV file with PowerShell | Automation and Active Directory |
| 4 | More Group Policy | Add drive mapping, screen lock and desktop settings | Policy management |
| 5 | GLPI and Active Directory | Let employees use their domain accounts in GLPI | LDAP integration |
| 6 | DHCP server | Assign client addresses automatically | Network services |
| 7 | BitLocker | Encrypt the client and store its recovery key in Active Directory | Endpoint security |
| 8 | Second domain controller | Keep sign-in and DNS available if one server is offline | Replication and recovery |
| 9 | Microsoft 365 and Entra ID | Practice cloud accounts, licences and MFA | Cloud administration |

## Quality Standards

Each phase should include:

- A clear objective and outcome.
- The device and tools used.
- Commands or settings that another technician can follow.
- Screenshots that support the results.
- A focused Git commit with a clear message.
