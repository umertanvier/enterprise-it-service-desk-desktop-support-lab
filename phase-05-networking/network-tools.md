# Network Troubleshooting Tools

This document covers the Windows command-line tools used during Phase 5 of the Northstar Professional Services Inc. IT Support Lab.

## 1. ipconfig /all

**Purpose:** Displays detailed network configuration for all network adapters.

**Command:**

```cmd
ipconfig /all
```

**Practical Use:**
- Identify IPv4 addresses.
- Check subnet masks.
- Identify DNS servers.
- Review DHCP status.
- Inspect available network adapters.

**Lab Result:** The client used IPv4 address `192.168.100.20` with DNS server `192.168.100.10` on its internal lab network.

## 2. ping

**Purpose:** Tests network connectivity between two devices.

**Command:**

```cmd
ping 192.168.100.10
```

**Practical Use:**
- Test connectivity with the Domain Controller.
- Identify packet loss.
- Check whether a destination responds to ICMP requests.

**Lab Result:** Four packets received successfully with zero packet loss.

## 3. nslookup

**Purpose:** Queries DNS servers to resolve domain names.

**Command:**

```cmd
nslookup northstar.local
```

**Practical Use:**
- Verify DNS name resolution.
- Identify the DNS server being queried.
- Check whether domain names resolve to the expected IP address.

**Lab Result:** `northstar.local` successfully resolved to `192.168.100.10`.

## 4. nslookup – SRV Record Query

**Purpose:** Queries DNS service records used by Active Directory.

**Command:**

```cmd
nslookup -type=SRV _ldap._tcp.dc._msdcs.northstar.local
```

**Practical Use:**
- Locate Active Directory Domain Controllers.
- Verify LDAP service discovery records.
- Inspect the advertised service port and target hostname.

**Lab Result:** Queried the LDAP SRV record for the Northstar Active Directory domain.

## 5. tracert

**Purpose:** Displays the network route taken to reach a destination.

**Command:**

```cmd
tracert 192.168.100.10
```

**Practical Use:**
- Identify network hops.
- Investigate routing issues.
- Determine where connectivity problems may occur.

**Lab Result:** The Domain Controller was reached successfully through the internal lab network.

## 6. ipconfig /flushdns

**Purpose:** Clears the locally cached DNS resolver entries.

**Command:**

```cmd
ipconfig /flushdns
```

**Practical Use:**
- Clear outdated DNS cache entries.
- Assist with troubleshooting DNS resolution problems.
- Force Windows to obtain fresh DNS information when needed.

**Lab Result:** Successfully flushed the Windows DNS resolver cache.

## Summary

The commands above are commonly used by IT support technicians to inspect network configurations, test connectivity, diagnose DNS problems and investigate network routing issues.