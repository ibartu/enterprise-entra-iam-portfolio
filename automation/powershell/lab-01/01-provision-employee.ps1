#Phase 1: Provision Employee

param(
    [Parameter(Mandatory = $true)]
    [string]$TenantId,

    [Parameter(Mandatory = $true)]
    [string]$UserPrincipalName,

    [Parameter(Mandatory = $true)]
    [string]$GivenName,

    [Parameter(Mandatory = $true)]
    [string]$Surname,

    [Parameter(Mandatory = $true)]
    [string]$Department,

    [Parameter(Mandatory = $true)]
    [string]$JobTitle

)

$ErrorActionPreference = "Stop"

# Connect to Microsoft Graph
Connect-MgGraph `
    -TenantId $TenantId `
    -Scopes @(
    "User.Read.All"
    "User.Create"
    "Group.ReadBasic.All"
    "GroupMember.ReadWrite.All"
)
-ConTextScope Process -NoWelcome -ErrorAction Stop

#Get employee
$user = Get-MgUser -Filter "userPrincipalName eq '$UserPrincipalName'" `
    -Property @(
    "Id"
    "DisplayName"
    "UserPrincipalName"
    "UserType"
    "AccountEnabled"
    "Department"
    "JobTitle"
) -ErrorAction Stop

#Verified user
if ($user) {
    Write-Host "SKIPPED:User $($user.DisplayName) - $($user.UserPrincipalName) exists in the tenant $TenantId"
}
else {
    Write-Host "PASSED:User $UserPrincipalName does not exist in the tenant $TenantId. Provisioning user..."
    #Provision user logic here
    $confirmation = Read-Host "Type create to provision the user $UserPrincipalName"
    if ($confirmation -cne "create") {
        Write-Host "Cancelled:User provisioning for $UserPrincipalName was cancelled."
        return
    }
    $SecurePassword = Read-Host "Enter password for the new user" -AsSecureString
    try {
        $plainPassword = [System.Net.NetworkCredential]::new("", $SecurePassword).Password
        $displayName = "$GivenName $Surname" 
        $mailNickname = ($userPrincipalName -split "@")[0]
        $newUser = @{
            accountEnabled    = $true
            displayName       = $displayName
            mailNickname      = $mailNickname
            userPrincipalName = $UserPrincipalName
            passwordProfile   = @{
                forceChangePasswordNextSignIn = $true
                password                      = $plainPassword
            }
            givenName         = $GivenName
            surname           = $Surname
            department        = $Department
            jobTitle          = $JobTitle
        }

        $createdUser = New-MgUser -BodyParameter $newUser -ErrorAction Stop
        Write-Host "Created user $($createdUser.DisplayName) - $($createdUser.UserPrincipalName) successfully in the tenant $TenantId"
    }
    finally {
        if ($null -ne $newUser) {
            $newUser.passwordProfile.password = $null
        }
        Remove-Variable plainPassword, SecurePassword, newUser -ErrorAction SilentlyContinue
    }

}

$groupName = "HR_Department"
$user = Get-MgUser -UserId $UserPrincipalName -ErrorAction Stop
$groups = @(Get-MgGroup -Filter "displayName eq '$groupName'" -Property "id,displayName" -All -ErrorAction Stop)


if ($groups.Count -ne 1) {
    throw "HR_Department group not found or multiple groups with the same name exist."
}
$group = $groups[0]

$members = @(Get-MgGroupMember -GroupId $group.Id -All)

if ($members.Id -contains $user.Id) {
    Write-Host "SKIPPED:User $($user.DisplayName) - $($user.UserPrincipalName) is already a member of the group $groupName"
}
else {
    $memberReference = @{
        "@odata.id" = "https://graph.microsoft.com/v1.0/directoryObjects/$($user.Id)"
    }
    New-MgGroupMemberByRef -GroupId $group.Id -BodyParameter $memberReference -ErrorAction Stop
    Write-Host "Added user $($user.DisplayName) - $($user.UserPrincipalName) to the group $groupName successfully."
}

$verifiedMembers = @(Get-MgGroupMember -GroupId $group.Id -All)
if ($verifiedMembers.Id -notcontains $user.Id) {
    throw "Failed to add user"
}

Write-Host "Verified:Group membership verified"
