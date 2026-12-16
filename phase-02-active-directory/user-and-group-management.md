
# Active Directory User and Group Management

## Overview

Created and organized employee accounts and security groups in the `northstar.local` Active Directory domain.

## 1. User Accounts

| Employee Name | Username | Department |
|---|---|---|
| John Smith | jsmith | IT |
| Sarah Johnson | sjohnson | Finance |
| Michael Brown | mbrown | HR |

All user accounts were created in their respective department Organizational Units.

## 2. Security Groups

Created the following Global Security Groups under the Northstar Users OU:

| Group Name | Purpose |
|---|---|
| GG-IT-Administrators | IT department access |
| GG-Finance-Users | Finance department access |
| GG-HR-Users | HR department access |

## 3. Group Membership

Configured the following memberships:

- John Smith → GG-IT-Administrators
- Sarah Johnson → GG-Finance-Users
- Michael Brown → GG-HR-Users

## 4. Computer Account Management

- Joined `NORTH-CLIENT01` to the `northstar.local` domain.
- Moved its computer account into the `Northstar Computers` OU.

## 5. Validation

- Verified employee accounts in Active Directory Users and Computers.
- Verified security group membership.
- Successfully signed in to Windows 11 using `NORTHSTAR\jsmith`.

## Outcome

Demonstrated practical Active Directory user provisioning, Organizational Unit management, security group creation, and group membership administration.
