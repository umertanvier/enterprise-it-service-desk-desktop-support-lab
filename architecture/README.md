# Network Design

This document covers the lab's virtual network, IP addressing, DNS and connectivity tests. For the overall system layout, see [Lab Architecture](README.md).

## Network Diagram

```mermaid
flowchart TB
    SW["Northstar-Lab-Internal<br/>Hyper-V internal switch<br/>192.168.100.0/24"]
    HOST["Host: UMER<br/>192.168.100.1"]
    DC["Northstar-DC01<br/>AD DS and DNS<br/>192.168.100.10"]
    CL["NORTH-CLIENT01<br/>192.168.100.20<br/>DNS: 192.168.100.10"]
    E2["Second client adapter<br/>Ethernet 2 (mshome.net)"]

    HOST --- SW
    DC --- SW
    CL --- SW
    CL -.- E2
```

## Virtual Switch

| Setting | Value |
|---|---|
| Name | Northstar-Lab-Internal |
| Type | Hyper-V Internal |
| Network | 192.168.100.0/24 |
| Subnet mask | 255.255.255.0 |
| Usable addresses | 192.168.100.1 to 192.168.100.254 |

An internal switch allows traffic between the virtual machines and the host. It does not connect them to the physical network or the internet.

## IP Addressing

| Device | IP address | Assignment | DNS server |
|---|---|---|---|
| Host virtual adapter (UMER) | 192.168.100.1 | Static | Not used for lab DNS |
| Northstar-DC01 | 192.168.100.10 | Static | 192.168.100.10 |
| NORTH-CLIENT01 | 192.168.100.20 | Static | 192.168.100.10 |

The lab adapters need no default gateway because all three devices are on the same subnet.

### Second client adapter

The client has a second adapter, **Ethernet 2**, with the DNS suffix `mshome.net`. Windows uses this suffix for shared (NAT) networks, including the Hyper-V Default Switch. This adapter is separate from the lab network. Domain traffic uses `192.168.100.0/24`.

## DNS

Northstar-DC01 hosts DNS for `northstar.local`. The client uses it as its DNS server because domain-joined computers find their domain controller through DNS service (SRV) records.

| Query from the client | Result |
|---|---|
| `northstar.local` | 192.168.100.10 |
| `_ldap._tcp.dc._msdcs.northstar.local` (SRV) | `northstar-dc01.northstar.local`, port 389 |

**Observed behaviour:** `nslookup` first reported a two-second timeout and showed the server name as `UnKnown`. Both queries then returned the correct answer. This pattern is typical when no reverse (PTR) record exists for the DNS server.

## Domain Controller Ports

| Port | Service | Used for | Result from host |
|---|---|---|---|
| TCP 53 | DNS | Name resolution | Open |
| TCP 88 | Kerberos | Domain sign-in | Open |
| TCP 389 | LDAP | Directory queries | Open |
| TCP 445 | SMB | Group Policy files and file sharing | Open |

These ports were tested from the host with [`Test-NorthstarNetwork.ps1`](../phase-08-powershell/scripts/Test-NorthstarNetwork.ps1).

## Connectivity Tests

| Test | Run from | Result |
|---|---|---|
| `ping 192.168.100.10` | Client | 4 sent, 4 received, 0% loss |
| DNS lookup of `northstar.local` | Client and host | Resolved |
| Domain controller port test | Host | All 4 ports open |

## Troubleshooting Order

When the client cannot reach the domain, check in this order:

1. **IP settings:** run `ipconfig /all` and confirm the address and DNS server.
2. **Connectivity:** run `ping 192.168.100.10`.
3. **Name resolution:** run `nslookup northstar.local`.
4. **Domain controller records:** run `nslookup -type=SRV _ldap._tcp.dc._msdcs.northstar.local`.
5. **Service ports:** run `Test-NetConnection 192.168.100.10 -Port 389`.
6. **DNS cache:** run `ipconfig /flushdns` and test again.

## Recommended Production Design

This is a sample network plan for a 50-person office based on the lab design.

| Network | VLAN | Subnet | Addressing |
|---|---|---|---|
| Servers | 10 | 192.168.10.0/24 | Static |
| Workstations | 20 | 192.168.20.0/24 | DHCP |
| Printers | 30 | 192.168.30.0/24 | DHCP reservations |
| Guest Wi-Fi | 40 | 192.168.40.0/24 | DHCP, internet access only |

Supporting recommendations:

- Use two DNS servers so that name resolution continues if one is offline.
- Create a reverse lookup zone with PTR records for servers.
- Use a firewall to control traffic between VLANs.
- Connect branch offices through a site-to-site VPN.

## Evidence

| What it shows | Source |
|---|---|
| Client IP settings and second adapter | [Screenshot](../screenshots/phase-05/client-ip-configuration.png) |
| Ping to the domain controller | [Screenshot](../screenshots/phase-05/domain-controller-ping.png) |
| DNS resolution | [Screenshot](../screenshots/phase-05/dns-resolution.png) |
| Active Directory SRV record | [Screenshot](../screenshots/phase-05/active-directory-dns-records.png) |
| Port tests from the host | [Screenshot](../screenshots/phase-08/northstar-network-diagnostics.png) |

## Related Documentation

- [Phase 1: Network Configuration](../phase-01-infrastructure/network-configuration.md)
- [Phase 5: Networking Support](../phase-05-networking/README.md)
