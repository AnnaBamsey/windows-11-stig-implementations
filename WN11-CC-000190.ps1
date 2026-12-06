<#
.SYNOPSIS
    This PowerShell script ensures that AutoPlay is disabled for all drives.

.NOTES
    Author          : Anna Bamsey
    LinkedIn        : linkedin.com/in/annabamsey/
    GitHub          : github.com/AnnaBamsey
    Date Created    : 2026-12-06
    Last Modified   : 2026-12-06
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000190
    Documentation   : https://stigaview.com/products/win11/v2r5/WN11-CC-000190/

.TESTED ON
    Date(s) Tested  : 2026-12-06
    Tested By       : Anna Bamsey
    Systems Tested  : Windows 11 Pro (Azure VM)
    PowerShell Ver. : 5.1

.USAGE
    Run in PowerShell as Administrator, then rescan with Tenable.
    Example syntax:
    PS C:\> .\WN11-CC-000190.ps1
#>

# Registry location the STIG checks
$regPath   = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer"
$valueName = "NoDriveTypeAutoRun"
$required  = 255

# Create the key if it does not exist yet
if (-not (Test-Path $regPath)) {
    New-Item -Path $regPath -Force | Out-Null
}

# Set the required value (REG_DWORD)
New-ItemProperty -Path $regPath -Name $valueName -PropertyType DWord -Value $required -Force | Out-Null

# Show the result so it can be checked
$current = (Get-ItemProperty -Path $regPath -Name $valueName).$valueName
Write-Output "WN11-CC-000190: $valueName is now $current (required: $required)."
