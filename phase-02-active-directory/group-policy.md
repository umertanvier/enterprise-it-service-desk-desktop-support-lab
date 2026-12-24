# Group Policy Configuration

## Overview

Password and account lockout settings for Northstar Professional Services Inc. are managed centrally through the Default Domain Policy.

| Item | Value |
|---|---|
| Domain | `northstar.local` |
| Domain controller | Northstar-DC01 |
| Client workstation | NORTH-CLIENT01 |
| Policy | Default Domain Policy |

## 1. Password Policy

**Location:** Computer Configuration → Policies → Windows Settings → Security Settings → Account Policies → Password Policy

| Policy | Configured value |
|---|---|
| Enforce password history | 20 passwords remembered |
| Maximum password age | 45 days |
| Minimum password age | 1 day |
| Minimum password length | 8 characters |
| Password must meet complexity requirements | Enabled |
| Store passwords using reversible encryption | Disabled |

## 2. Account Lockout Policy

**Location:** Computer Configuration → Policies → Windows Settings → Security Settings → Account Policies → Account Lockout Policy

| Policy | Configured value |
|---|---|
| Account lockout threshold | 5 invalid logon attempts |
| Account lockout duration | 15 minutes |
| Reset account lockout counter after | 15 minutes |
| Allow Administrator account lockout | Enabled |

## 3. Group Policy Update

The following command was run on the domain controller and the Windows 11 client to refresh Group Policy:

```powershell
gpupdate /force
```

## 4. Verification

The following command was run on the Windows 11 client to review the applied Group Policy information:

```powershell
gpresult /r
```

## 5. Why These Settings Matter

- **Password history** prevents users from reusing recent passwords.
- **Minimum password age** stops users from changing passwords repeatedly to get back to an old one.
- **Length and complexity** make passwords harder to guess.
- **Account lockout** slows down repeated password-guessing attempts.

## 6. Evidence

- [Password policy](../screenshots/phase-02/passowrd-policy.png)
- [Account lockout policy](../screenshots/phase-02/Account-lockout-policy.png)

## Outcome

The Northstar domain has central password and account lockout policies, managed through Group Policy.
