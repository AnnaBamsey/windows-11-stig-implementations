# Windows 11 STIG Implementations

I fixed 10 failed DISA STIG checks on a Windows 11 VM using PowerShell scripts, then confirmed each fix with a Tenable compliance scan. This was part of the Log(N) Pacific Cyber Range internship.

| | |
|---|---|
| **System** | Windows 11 Pro VM in Azure (lab) |
| **Scanner** | Tenable Vulnerability Management |
| **Audit** | DISA Microsoft Windows 11 STIG v2r11 |
| **Scripts** | PowerShell 5.1 |

## Results

| STIG ID | Description | Before | After | Script |
|---|---|---|---|---|
| WN11-AU-000500 | Application event log size must be at least 32 MB | Failed | Passed | [View](WN11-AU-000500.ps1) |
| WN11-AU-000505 | Security event log size must be large enough | Failed | Passed | [View](WN11-AU-000505.ps1) |
| WN11-AU-000510 | System event log size must be at least 32 MB | Failed | Passed | [View](WN11-AU-000510.ps1) |
| WN11-CC-000005 | Camera access from the lock screen must be disabled | Failed | Passed | [View](WN11-CC-000005.ps1) |
| WN11-CC-000010 | Lock screen slide shows must be disabled | Failed | Passed | [View](WN11-CC-000010.ps1) |
| WN11-CC-000038 | WDigest authentication must be disabled | Failed | Passed | [View](WN11-CC-000038.ps1) |
| WN11-CC-000066 | Command line data must be included in process creation events | Failed | Passed | [View](WN11-CC-000066.ps1) |
| WN11-CC-000180 | AutoPlay must be turned off for non volume devices | Failed | Passed | [View](WN11-CC-000180.ps1) |
| WN11-CC-000185 | AutoRun commands must be blocked | Failed | Passed | [View](WN11-CC-000185.ps1) |
| WN11-CC-000190 | AutoPlay must be disabled for all drives | Failed | Passed | [View](WN11-CC-000190.ps1) |

## Steps

1. Created the VM and ran a baseline scan with the Windows 11 STIG audit.
2. Chose 10 failed checks and looked up what setting each one needs.
3. Fixed the first one by hand in Group Policy, rescanned to see it pass, then undid it to see it fail again. This showed me which registry value the scan reads.
4. Wrote a PowerShell script for each STIG and ran them as Administrator.
5. Rescanned. All 10 passed.

## Screenshots

**Before:** event log size checks failed

![Before](01-baseline-failed.png)

**After:** event log size checks passed

![Event logs passed](02-au-passed.png)

**After:** lock screen, WDigest and command line checks passed

![CC checks passed](03-cc-passed.png)

**After:** AutoPlay and AutoRun checks passed

![AutoPlay passed](04-autoplay-passed.png)

## Notes

* The first scan could not read the registry (REG_ERROR_HKLM_CONNECT). For this lab I enabled LocalAccountTokenFilterPolicy and the Remote Registry service so the scanner could log in. In a real company a dedicated scan account would be used instead.
* For the Security log, the STIG asks for 1024000 KB, but the Tenable audit checks for 5120000 KB. I set 5120000 so it meets both.
