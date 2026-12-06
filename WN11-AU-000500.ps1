<#
.SYNOPSIS
    This PowerShell script ensures that the maximum size of the Windows Application event log is at least 32768 KB (32 MB).

.NOTES
    Author          : Anna Bamsey
    LinkedIn        : linkedin.com/in/annabamsey/
    GitHub          : github.com/AnnaBamsey
    Date Created    : 2026-12-06
    Last Modified   : 2026-12-06
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-AU-000500
    Documentation   : https://stigaview.com/products/win11/v2r5/WN11-AU-000500/

.TESTED ON
    Date(s) Tested  : 2026-12-06
    Tested By       : Anna Bamsey
    Systems Tested  : Windows 11 Pro (Azure VM)
    PowerShell Ver. : 5.1

.USAGE
    Run in PowerShell as Administrator, then rescan with Tenable.
    Example syntax:
    PS C:\> .\WN11-AU-000500.ps1
#>

# Registry location the STIG checks
$regPath   = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\EventLog\Application"
$valueName = "MaxSize"
$minSizeKB = 32768

# Create the key if it does not exist yet
if (-not (Test-Path $regPath)) {
    New-Item -Path $regPath -Force | Out-Null
}

# Set the maximum log size (REG_DWORD, in KB)
New-ItemProperty -Path $regPath -Name $valueName -PropertyType DWord -Value $minSizeKB -Force | Out-Null

# Show the result so it can be checked
$current = (Get-ItemProperty -Path $regPath -Name $valueName).$valueName
Write-Output "Application event log MaxSize is now $current KB (STIG requires $minSizeKB or greater)."
