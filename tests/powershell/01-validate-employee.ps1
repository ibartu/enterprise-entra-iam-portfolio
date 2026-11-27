#Phase 1: Provision Employee

param(
    [Parameter(Mandatory=$true)]
    [string]$TenantId,

    [Parameter(Mandatory=$true)]
    [string]$UserPrincipalName
)

$ErrorActionPreference = "Stop"
$groupName = "HR_Department"

# Connect to Microsoft Graph
Connect-MgGraph `
-TenantId $TenantId `
-Scopes "User.Read.All", "Group.ReadBasic.All","GroupMember.ReadBasic.All" `
-ContextScope Process -NoWelcome

#Get employee
$user = Get-MgUser `
-UserId $UserPrincipalName `
-Property "id,displayName,mail,userPrincipalName ,userType,accountEnabled" 

#Verified user
if($user.UserType -ne "Member" -or $user.AccountEnabled -ne $true) 
{
    throw "Employee attributes do not match expected values."
}

Write-Host "PASS:Employee attributes verified successfully."


#Get Security Group
$groups= @(Get-MgGroup -Filter "displayName eq '$groupName'" -All)

if($groups.Count -ne 1){
    throw "Expected exactly one HR security group."
}

$group = $groups[0]
Write-Host "PASS: HR security group verified successfully."

#Verified membership
$members= @(Get-MgGroupMember -GroupId $group.Id -All)
if(-not ($members.Id -contains $user.Id)){
    throw "Employee is not a member of the HR security group."
}

Write-Host "PASS: Employee is a member of the HR security group."