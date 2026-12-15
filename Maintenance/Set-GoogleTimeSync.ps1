<#
.SYNOPSIS
    Sets the time zone to Eastern and syncs the clock with Google's time servers.

.DESCRIPTION
    Sets the time zone, points the Windows Time service at time.google.com, restarts
    the service and forces a sync.

    The time zone is fixed to Eastern Standard Time. Change the first command if you
    are somewhere else.

.EXAMPLE
    .\Set-GoogleTimeSync.ps1

.NOTES
    Requires   : Run as Administrator.
    WARNING    : For standalone PCs. A domain-joined PC should take time from its
                 domain controller, and this script switches that off.
    Repository : PowerShell admin scripts by LinderFusion Tech
#>

# Step 1: Set the time zone to Eastern Time
Set-TimeZone -Id "Eastern Standard Time"

# Step 2: Configure Google's NTP server as the time source
Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Services\w32time\Parameters" -Name "NtpServer" -Value "time.google.com,0x8"

# Step 3: Change the synchronization type to NTP
Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Services\w32time\Parameters" -Name "Type" -Value "NTP"

# Step 4: Restart the Windows Time service to apply changes
Restart-Service w32Time

# Step 5: Force a time synchronization
w32tm /resync /force
