# Case Study 002: Network Connectivity & Domain Services Incident

## Organization
Northstar Professional Services Inc.

## Incident Summary
A simulated Windows 11 workstation required troubleshooting to verify connectivity with the organization's Active Directory Domain Controller and DNS services.

## Environment
- Client: Northstar-Client01
- Domain Controller: Northstar-DC01
- Domain: northstar.local
- Client IP: 192.168.100.20
- Domain Controller IP: 192.168.100.10
- Lab Network: 192.168.100.0/24

## Investigation
1. Reviewed client IP configuration using `ipconfig`.
2. Verified DNS server configuration.
3. Tested connectivity to the Domain Controller.
4. Queried domain controller discovery using `nltest`.
5. Tested DNS resolution for domain services.
6. Checked connectivity to essential network service ports.

## Tools Used
- `ipconfig`
- `ping`
- `nslookup`
- `nltest`
- PowerShell `Test-NetConnection`

## Outcome
Successfully verified:
- Client network configuration.
- Domain Controller discovery.
- DNS resolution for the Northstar domain.
- Connectivity to essential domain service ports.

## Skills Demonstrated
- TCP/IP Troubleshooting
- DNS Administration
- Active Directory Connectivity
- Windows Networking
- PowerShell Diagnostics

## Project Environment
This case study documents practical validation performed in the simulated Northstar IT Support Lab.