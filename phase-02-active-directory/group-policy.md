
# Group Policy Configuration

## Overview
Configured centralized Group Policy settings for Northstar Professional Services Inc. using the Default Domain Policy.

**Domain:** northstar.local  
**Domain Controller:** Northstar-DC01  
**Client Workstation:** NORTH-CLIENT01

## 1. Password Policy

Configured under:

Computer Configuration → Policies → Windows Settings → Security Settings → Account Policies → Password Policy

| Policy | Configured Value |
|---|---|
| Enforce password history | 5 passwords remembered |
| Maximum password age | 15 days |
| Minimum password age | 1 day |
| Minimum password length | 8 characters |
| Password must meet complexity requirements | Enabled |
| Store passwords using reversible encryption | Disabled |

## 2. Account Lockout Policy

Configured under:

Account Policies → Account Lockout Policy

| Policy | Configured Value |
|---|---|
| Account lockout threshold | 5 invalid logon attempts |
| Account lockout duration | 15 minutes |
| Reset account lockout counter after | 15 minutes |

## 3. Group Policy Update

Executed the following command on the Domain Controller and Windows 11 client:

```powershell
gpupdate /force
```

This refreshes Group Policy settings on the systems.

## 4. Verification

Executed the following command on the Windows 11 client to review applied Group Policy information:

```powershell
gpresult /r
```

## 5. Evidence

Screenshots are stored in:

`screenshots/phase-02/`

- `password-policy.png`
- `account-lockout-policy.png`

## Outcome

Centralized password security and account lockout policies were configured for the Northstar domain to demonstrate basic enterprise Active Directory security administration.
