
# Active Directory Domain Configuration

## Environment Details

| Item | Configuration |
|---|---|
| Organization | Northstar Professional Services Inc. |
| Domain Name | northstar.local |
| NetBIOS Name | NORTHSTAR |
| Domain Controller | Northstar-DC01 |
| Server Operating System | Windows Server 2025 Standard Evaluation |
| Server IP Address | 192.168.100.10 |
| DNS Server | 192.168.100.10 |

## Active Directory Deployment

- Installed the Active Directory Domain Services (AD DS) role.
- Promoted the server to a Domain Controller.
- Created a new Active Directory forest: `northstar.local`.
- Configured DNS during domain controller promotion.
- Enabled Global Catalog.
- Restarted the server after promotion.
- Signed in using the domain Administrator account.

## Organizational Units

Created the following Organizational Units:

- Northstar Users
- Northstar Computers
- IT Department
- Finance Department
- HR Department

## Domain Workstation

| Item | Configuration |
|---|---|
| Computer Name | NORTH-CLIENT01 |
| Operating System | Windows 11 Pro |
| IP Address | 192.168.100.20 |
| Domain | northstar.local |
| DNS Server | 192.168.100.10 |

The Windows 11 workstation was successfully joined to the Northstar domain. Its computer account was moved into the `Northstar Computers` OU.

## Domain Login Verification

Successfully tested domain authentication on the Windows 11 workstation using:

- Domain: `northstar.local`
- Test account: `NORTHSTAR\jsmith`

## Outcome

A functional Active Directory domain environment was established with a Windows Server 2025 Domain Controller and a domain-joined Windows 11 workstation.
