# Network Configuration

## Overview

The lab uses a Hyper-V internal virtual switch to connect the Windows host, the server and the client.

| Setting | Configuration |
|---|---|
| Virtual switch | Northstar-Lab-Internal |
| Switch type | Internal |
| Network | 192.168.100.0/24 |
| Subnet mask | 255.255.255.0 |

## IP Address Allocation

| Device | IP address | Purpose |
|---|---|---|
| Host virtual adapter | 192.168.100.1 | Communication between the host and VMs |
| Northstar-DC01 | 192.168.100.10 | Domain controller and DNS server |
| NORTH-CLIENT01 | 192.168.100.20 | Employee workstation |

## Server Network Settings

- IPv4 address: `192.168.100.10` (static)
- Subnet mask: `255.255.255.0`
- Default gateway: Not configured
- DNS server: `192.168.100.10`

## Client Network Settings

- Virtual machine name: Northstar-Client01
- Windows computer name: NORTH-CLIENT01
- IPv4 address: `192.168.100.20` (static)
- Subnet mask: `255.255.255.0`
- Default gateway: Not configured on the lab adapter
- DNS server: `192.168.100.10`

## Related Documentation

- [Network Design](../architecture/network-design.md)
- [Phase 5: Networking Support](../phase-05-networking/README.md)
