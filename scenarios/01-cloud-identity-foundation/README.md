# LAB-01 — Cloud Identity Foundation

## Overview

This lab demonstrates identity management and employee provisioning using Microsoft Entra ID and Microsoft Graph PowerShell in the fictional Bartu Finance Holding (BFH) environment.

## Business Scenario

BFH requires a consistent and repeatable process for onboarding employees and assigning department-based access.

The objective is to reduce manual identity administration, prevent duplicate provisioning, and ensure appropriate group membership.

## Implementation

### 1. User and Group Management

- Created cloud-only employee identities.
- Configured security groups.
- Assigned and verified group memberships.

### 2. Microsoft Graph Integration

- Established delegated authentication using Microsoft Graph PowerShell.
- Implemented permission-scoped API access.
- Retrieved and validated user and group information.

### 3. Automated Employee Provisioning

Developed a PowerShell script supporting:

- User existence checks
- New employee account creation
- Employee attribute configuration
- Interactive provisioning confirmation
- Temporary password handling
- Department validation
- Security group membership assignment
- Duplicate operation prevention
- Membership verification

## Technologies

- Microsoft Entra ID
- Microsoft Graph PowerShell SDK
- PowerShell 7

## Security Considerations

- Scoped Microsoft Graph permissions
- Tenant identification and validation
- Department-based membership validation
- Interactive confirmation before account creation
- No hardcoded credentials
- Password change required at first sign-in

### Emergency Access Accounts

- Created two cloud-only emergency administrator accounts.
- Assigned the Global Administrator role.
- Configured Microsoft Authenticator MFA.
- Verified administrative access for the accounts.


## Testing

| Test Case                            | Result |
| ------------------------------------ | ------ |
| Create a new employee                | Passed |
| Detect an existing employee          | Passed |
| Prevent duplicate user creation      | Passed |
| Assign employee to HR security group | Passed |
| Detect existing group membership     | Passed |
| Verify group membership              | Passed |

