# GLPI Configuration

## Environment
- Application: GLPI 12.0.3
- Local URL: http://glpi.local
- Web server: Apache (XAMPP)
- PHP: 8.3.37
- Database: MySQL/MariaDB
- Host OS: Windows 11 Pro

## Installation
GLPI was installed locally using XAMPP. Apache virtual host configuration was created to access GLPI through `glpi.local`.

Database initialization and OAuth key generation were completed successfully.

## Company Entity Structure

```text
Root Entity
└── Northstar Professional Services Inc.
    ├── IT Department
    ├── Human Resources
    ├── Finance Department
    └── Operations Department
```

## Locations
- Toronto Head Office
- Vancouver Branch
- Montreal Branch

## Support Groups
- IT Support Team
- HR Team
- Finance Team
- Operations Team

## User Profiles
GLPI built-in profiles used:
- Super-Admin
- Admin
- Technician
- Supervisor
- Hotliner
- Self-Service
- Observer
- Read-Only

## Asset Management
Registered workstation:

| Property | Value |
|---|---|
| Name | NORTH-CLIENT01 |
| Manufacturer | Dell |
| Model | Latitude 7290 |
| Serial Number | LAB-DL7290-001 |
| Inventory Number | NS-IT-001 |
| Status | In Use |
| User | normal |
| Technician | tech |

## Result
GLPI is operational and configured with Northstar's organizational structure, support groups, locations, and a registered workstation.