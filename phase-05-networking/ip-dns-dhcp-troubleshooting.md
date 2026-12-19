# IP, DNS and DHCP Troubleshooting

## Overview

This document records network configuration and DNS troubleshooting activities performed on the Northstar Professional Services Inc. Windows 11 client.

## 1. IP Configuration

**Tool:** `ipconfig /all`

The client network configuration was inspected to identify its IP address, subnet mask, DNS server and DHCP status.

| Setting | Lab Configuration |
|---|---|
| Computer Name | NORTH-CLIENT01 |
| IPv4 Address | 192.168.100.20 |
| Subnet Mask | 255.255.255.0 |
| DNS Server | 192.168.100.10 |
| DHCP Enabled | No |
| Default Gateway | Blank on internal lab adapter |

**Result:** The client was using the expected static IP configuration on the Northstar internal lab network.

## 2. Network Connectivity

**Tool:** `ping`

**Command:**

```cmd
ping 192.168.100.10
```

**Result:**
- Packets Sent: 4
- Packets Received: 4
- Packets Lost: 0

**Outcome:** Successful communication with the Northstar Domain Controller.

## 3. DNS Resolution

**Tool:** `nslookup`

**Command:**

```cmd
nslookup northstar.local
```

**Result:** The domain successfully resolved to `192.168.100.10`.

The DNS server appeared as Unknown in the output. This can occur when a reverse DNS lookup cannot identify the DNS server's hostname. It did not prevent successful domain name resolution.

## 4. Active Directory DNS Records

**Command:**

```cmd
nslookup -type=SRV _ldap._tcp.dc._msdcs.northstar.local
```

**Purpose:** Verify LDAP service discovery records used by Active Directory clients to locate Domain Controllers.

**Outcome:** Queried the Northstar domain's LDAP SRV record and inspected the returned service information.

## 5. Network Route Testing

**Tool:** `tracert`

**Command:**

```cmd
tracert 192.168.100.10
```

**Outcome:** The trace successfully reached the Northstar Domain Controller through the internal lab network.

## 6. DNS Cache Troubleshooting

**Command:**

```cmd
ipconfig /flushdns
```

**Purpose:** Clear locally cached DNS resolver entries.

**Outcome:** The Windows DNS resolver cache was successfully flushed.

## 7. DHCP Configuration Notes

The client was configured with a static IPv4 address on the internal lab adapter.

DHCP troubleshooting was not performed as a separate practical exercise in this phase.

## Conclusion

The networking exercises demonstrated the ability to inspect Windows IP configuration, verify connectivity with a Domain Controller, troubleshoot DNS resolution, query Active Directory service records, inspect network routes and clear the DNS resolver cache.

These are essential troubleshooting skills for an IT Support and Desktop Support environment.