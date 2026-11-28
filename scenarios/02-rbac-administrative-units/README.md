# LAB-02 — RBAC & Administrative Units

## Overview

Implemented scoped Role-Based Access Control (RBAC) using Microsoft Entra ID Administrative Units in the Bartu Finance Holding (BFH) lab environment.

## Business Scenario

BFH requires IT administrators to manage employees within their assigned departments without granting tenant-wide administrative privileges.

## Implementation

- Created the `AU-BFH-HR` Administrative Unit.
- Configured dynamic membership based on the `Human Resources` department attribute.
- Created a dedicated HR IT administrator account.
- Assigned the built-in User Administrator role scoped to `AU-BFH-HR`.
- Configured Microsoft Authenticator MFA for the administrator.

## Access Control Validation

| Test Case                                     | Result             |
| ----------------------------------            | ------------------ |
| Dynamic HR user membership                    | Passed             |
| Modify HR employee properties                 | Passed             |
| Modify Active Directory employee properties   | Denied as expected |

## Evidence

### Dynamic Administrative Unit

![Dynamic AU Membership](evidence/01-dynamic-au.png)

### Scoped RBAC Assignment

![Scoped User Administrator Role](evidence/02-scoped-role.png)

### Access Control Validation

![HR vs Active Directory Access Validation](evidence/03-access-validation.png)

## Security Principles

- Least-privilege administration
- Role-Based Access Control (RBAC)
- Scoped administrative permissions
- Attribute-based dynamic membership

## Technologies

- Microsoft Entra ID
- Administrative Units
- Microsoft Entra RBAC
- Dynamic Membership Rules
