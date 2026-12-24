# Phase 7 – Practical IT Support Scenarios

## Overview

This phase consolidates practical IT support activities performed throughout the Northstar Professional Services Inc. lab.

The focus is on realistic employee support incidents, troubleshooting, service desk ticket handling, technical investigation and resolution.

The scenarios build on the Active Directory, GLPI Service Desk, desktop support, networking and endpoint security configurations completed in earlier phases.

## Support Tickets and Scenarios Practiced

### 1. Slow Computer / Performance Issue
- Investigated a computer running slowly.
- Reviewed system performance and resource usage.
- Practiced basic Windows maintenance and troubleshooting.
- Created and closed GLPI Ticket #1.

### 2. Desktop Maintenance and Troubleshooting
- 7-Zip installation and verification.
- Disk Cleanup and temporary file maintenance.
- Print Spooler service troubleshooting.
- System File Checker (SFC) verification.

### 3. Network Connectivity Issue
- Verified client IP configuration.
- Tested connectivity to the domain controller.
- Investigated DNS resolution.
- Tested Active Directory DNS SRV records.
- Flushed the DNS resolver cache.
- Verified network connectivity using Windows networking tools.

### 4. Endpoint Security Investigation
- Reviewed Windows Security protection status.
- Verified Microsoft Defender real-time protection.
- Performed a full antivirus scan.
- Reviewed Windows Defender Firewall profiles.
- Checked User Account Control configuration.
- Reviewed BitLocker drive encryption status.

### 5. Active Directory Account Lockout – Practice Scenario
- Investigate an employee unable to sign in.
- Check account lockout status in Active Directory.
- Unlock the affected account.
- Verify account status after the action.

### 6. Password Reset Request – Practice Scenario
- Review an employee password reset request.
- Verify the correct user account.
- Perform an authorized password reset.
- Review password-change requirements.

### 7. Shared Folder Access Denied – Practice Scenario
- Investigate an employee unable to access a departmental folder.
- Review security group membership.
- Check NTFS and share permissions.
- Verify access after permission correction.

### 8. Software Installation Request – Practice Scenario
- Review an employee software installation request.
- Verify the requested application and authorization.
- Perform installation in the lab where supported.
- Verify application availability.

## Service Desk Workflow

The support scenarios follow a structured IT service desk workflow:

1. Employee reports an incident or service request.
2. Technician reviews and categorizes the ticket.
3. Impact and priority are assessed.
4. Ticket is assigned to the appropriate support group.
5. Technical investigation is performed.
6. Root cause and corrective action are documented.
7. Resolution is verified.
8. Ticket is updated and closed.

## Tools and Technologies

- GLPI 12.0.3
- Active Directory Users and Computers
- Windows Server 2025
- Windows 11 Pro lab client
- Windows Security and Microsoft Defender
- Windows Defender Firewall
- Command Prompt and PowerShell
- Windows networking and troubleshooting utilities

## Lab Environment

- Organization: Northstar Professional Services Inc.
- Domain: northstar.local
- Domain Controller: Northstar-DC01
- Domain Controller IP: 192.168.100.10
- Client Workstation: Northstar-Client01
- Client IP: 192.168.100.20
- Service Desk: GLPI 12.0.3

## Evidence

Screenshots and practical evidence from the completed phases are maintained in their respective folders under `screenshots/`.

## Outcome

This phase brings together practical IT support knowledge developed throughout the lab, including incident handling, desktop troubleshooting, Active Directory administration, networking, endpoint security and service desk operations.

All scenarios are part of an independent educational lab using the fictional Northstar organization.