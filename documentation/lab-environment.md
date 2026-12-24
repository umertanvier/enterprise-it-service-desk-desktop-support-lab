# Lab Environment

This guide describes the hardware and software used in the lab. It also explains how to rebuild, start and check the environment. For diagrams and design details, see [Architecture](../architecture/README.md).

## Host Computer

| Item | Specification |
|---|---|
| Model | Dell Latitude 7290 |
| Processor | Intel Core i7-8650U, 4 cores and 8 threads |
| Memory | 16 GB |
| Operating system | Windows 11 Pro |
| Virtualization | Microsoft Hyper-V |

## Virtual Machines

| Setting | Northstar-DC01 | Northstar-Client01 |
|---|---|---|
| Role | Domain controller and DNS server | Employee workstation |
| Operating system | Windows Server 2025 Standard Evaluation (Desktop Experience) | Windows 11 Pro |
| Windows computer name | Northstar-DC01 | NORTH-CLIENT01 |
| Generation | 2 | 2 |
| Startup memory | 4 GB, Dynamic Memory | 4 GB, Dynamic Memory |
| Maximum disk size | 80 GB | 64 GB |
| IP address | 192.168.100.10 | 192.168.100.20 |

## Software

| Software | Used for |
|---|---|
| Active Directory Domain Services | Users, groups, computers and sign-in |
| DNS Server | Name resolution for `northstar.local` |
| Group Policy Management | Password and account lockout policies |
| GLPI 12.0.3 | Tickets and asset records |
| XAMPP with PHP 8.3.37 | Web server and database for GLPI |
| Windows PowerShell | Diagnostics and reporting |
| Git and GitHub | Version control and publishing |

## Rebuild the Lab

These steps reproduce the core environment. Run all commands in PowerShell as an administrator.

### 1. Enable Hyper-V on the host

```powershell
Enable-WindowsOptionalFeature -Online -FeatureName Microsoft-Hyper-V -All
```

Restart the computer when prompted.

### 2. Create the lab network on the host

```powershell
New-VMSwitch -Name "Northstar-Lab-Internal" -SwitchType Internal
New-NetIPAddress -InterfaceAlias "vEthernet (Northstar-Lab-Internal)" -IPAddress 192.168.100.1 -PrefixLength 24
```

### 3. Create the virtual machines

1. Create both VMs in Hyper-V Manager using the settings above.
2. Connect both VMs to `Northstar-Lab-Internal`.
3. Enable Secure Boot and TPM on the client VM.
4. Install Windows Server 2025 and Windows 11 Pro.

### 4. Set up the domain controller

Set the computer name and static IP address first. Then run:

```powershell
Install-WindowsFeature AD-Domain-Services -IncludeManagementTools
Install-ADDSForest -DomainName "northstar.local" -DomainNetbiosName "NORTHSTAR" -InstallDns
```

The server restarts after promotion.

### 5. Join the client to the domain

The adapter name may be different on your computer. Use `Get-NetAdapter` to check it.

```powershell
New-NetIPAddress -InterfaceAlias "Ethernet" -IPAddress 192.168.100.20 -PrefixLength 24
Set-DnsClientServerAddress -InterfaceAlias "Ethernet" -ServerAddresses 192.168.100.10
Add-Computer -DomainName "northstar.local" -NewName "NORTH-CLIENT01" -Restart
```

### 6. Create users, groups and policies

Follow [Phase 2: Active Directory](../phase-02-active-directory/README.md).

### 7. Install the service desk

1. Install XAMPP on the host.
2. Create an Apache virtual host for `glpi.local`.
3. Install GLPI and connect it to the database.
4. Change the passwords of the default GLPI accounts.
5. Add departments, groups and assets as described in [Phase 3: Service Desk](../phase-03-service-desk/README.md).

## Start and Stop the Lab

**Start in this order:**

1. Northstar-DC01
2. Northstar-Client01, after the server has fully started
3. Apache and MySQL in the XAMPP Control Panel

**Stop in this order:**

1. Northstar-Client01
2. Northstar-DC01
3. Apache and MySQL

The domain controller starts first because the client depends on it for DNS and domain sign-in.

## Health Checks

| Check | Run on | Command | Expected result |
|---|---|---|---|
| Server is reachable | Client | `ping 192.168.100.10` | Four replies |
| DNS works | Client | `nslookup northstar.local` | 192.168.100.10 |
| Domain is available | Server | `Get-ADDomain` | Details for `northstar.local` |
| Domain trust is healthy | Client | `Test-ComputerSecureChannel` | `True` |
| Policies are applied | Client | `gpresult /r` | Default Domain Policy is listed |
| Service desk works | Host | Open `http://glpi.local` | GLPI sign-in page |

## Common Problems

| Problem | Likely cause | What to do |
|---|---|---|
| Client cannot find the domain | Wrong DNS server | Set DNS to 192.168.100.10 |
| Client cannot reach the server | VM is off or on a different switch | Start the VM and check its virtual switch |
| Domain trust error at sign-in | Client was restored from an old checkpoint | Run `Test-ComputerSecureChannel -Repair -Credential NORTHSTAR\Administrator` as a local administrator |
| GLPI does not open | Apache or MySQL is stopped | Start both in XAMPP |
| VM does not start | Not enough host memory | Close other applications and try again |

## Security and Maintenance

- Keep lab passwords out of screenshots, scripts and documents.
- Create a checkpoint before a major client change.
- Install Windows updates regularly.
- Track the expiry date of the Windows Server evaluation license.
- Use the lab only for learning and testing.
