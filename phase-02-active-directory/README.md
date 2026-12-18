
# Phase 2 – Active Directory & User Management

## Overview

Implemented a Windows Server 2025 Active Directory environment for Northstar Professional Services Inc., a simulated organization with approximately 50 employees.

## Environment

- Domain Controller: Northstar-DC01
- Domain: northstar.local
- NetBIOS: NORTHSTAR
- Client: NORTH-CLIENT01
- Server IP: 192.168.100.10
- Client IP: 192.168.100.20

## Tasks Completed

- Installed and configured Active Directory Domain Services.
- Created the northstar.local domain.
- Created five Organizational Units.
- Created three department user accounts.
- Created three Global Security Groups.
- Assigned users to department security groups.
- Joined a Windows 11 workstation to the domain.
- Configured centralized Password Policy.
- Configured Account Lockout Policy.
- Refreshed and verified Group Policy.

## Department Users

| Department | User | Username |
|---|---|---|
| IT | John Smith | jsmith |
| Finance | Sarah Johnson | sjohnson |
| HR | Michael Brown | mbrown |

## Security Configuration

- Minimum password length: 8 characters
- Password complexity: Enabled
- Account lockout threshold: 5 attempts
- Account lockout duration: 15 minutes

## Screenshots

Evidence is available in the main project directory:

`screenshots/phase-02/`

## Outcome

Successfully established a functional Active Directory domain with department-based user management, security groups, domain authentication, and centralized Group Policy configuration.
