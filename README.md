# Windows 11 DISA STIG Implementations

PowerShell scripts that apply 10 DISA STIG controls to a Windows 11 VM in Azure, each one verified with a Tenable compliance rescan. Completed as part of the Log(N) Pacific Cyber Range internship.

| | |
|---|---|
| **Target** | Windows 11 Pro VM in Azure (lab environment) |
| **Scanner** | Tenable Vulnerability Management, Advanced Network Scan |
| **Audit** | DISA Microsoft Windows 11 STIG v2r11 |
| **Result** | 10 failed controls fixed with PowerShell, all 10 passed on rescan |

## Results

| # | STIG ID | What it fixes | Before | After | Script |
|---|---|---|---|---|---|
| 1 | WN11-AU-000500 | Application event log size at least 32 MB | Failed | Passed | [View](scripts/WN11-AU-000500.ps1) |
| 2 | WN11-AU-000505 | Security event log size large enough to keep a week of records | Failed | Passed | [View](scripts/WN11-AU-000505.ps1) |
| 3 | WN11-AU-000510 | System event log size at least 32 MB | Failed | Passed | [View](scripts/WN11-AU-000510.ps1) |
| 4 | WN11-CC-000005 | Camera access from the lock screen disabled | Failed | Passed | [View](scripts/WN11-CC-000005.ps1) |
| 5 | WN11-CC-000010 | Lock screen slide shows disabled | Failed | Passed | [View](scripts/WN11-CC-000010.ps1) |
| 6 | WN11-CC-000038 | WDigest authentication disabled, so credentials are not kept in memory in plain text | Failed | Passed | [View](scripts/WN11-CC-000038.ps1) |
| 7 | WN11-CC-000066 | Command line data included in process creation events | Failed | Passed | [View](scripts/WN11-CC-000066.ps1) |
| 8 | WN11-CC-000180 | AutoPlay turned off for non-volume devices such as phones and cameras | Failed | Passed | [View](scripts/WN11-CC-000180.ps1) |
| 9 | WN11-CC-000185 | AutoRun commands blocked by default | Failed | Passed | [View](scripts/WN11-CC-000185.ps1) |
| 10 | WN11-CC-000190 | AutoPlay disabled for all drives | Failed | Passed | [View](scripts/WN11-CC-000190.ps1) |

The baseline scan found 151 failed controls out of 258. These 10 were fixed first because each one is a single registry setting that can be applied and verified quickly.

## Method

1. Created a Windows 11 Pro VM in Azure and ran a baseline Tenable scan with the DISA Windows 11 STIG audit.
2. Picked failed controls from the Audits tab and looked up each STIG ID to understand the required setting.
3. For the first STIG (WN11-AU-000500), applied the fix by hand in Group Policy, rescanned to confirm it passed, then undid it and rescanned to confirm it failed again. This showed exactly which setting the audit checks.
4. Wrote a PowerShell script for each control that creates the registry key if needed, sets the required value, and prints the result so it can be checked.
5. Ran the scripts as Administrator and rescanned. All 10 controls passed.

## Screenshots

**Baseline: log size controls failed**

![Baseline failed](01-baseline-failed.png)

**After the scripts: log size controls passed**

![Log size controls passed](02-au-passed.png)

**After the scripts: lock screen, WDigest and process command line controls passed**

![CC controls passed](03-cc-passed.png)

**After the scripts: AutoPlay and AutoRun controls passed**

![AutoPlay controls passed](04-autoplay-passed.png)

## What I Learned

* The first scan returned almost nothing because Tenable could not open the registry remotely (REG_ERROR_HKLM_CONNECT). Windows blocks remote admin access for local accounts by default, so for this lab I set LocalAccountTokenFilterPolicy and started the Remote Registry service. That default exists for a good reason, so in a real environment I would use a domain account or a dedicated scan account instead.
* The STIG text and the scanner's audit file do not always use the same value. The Security log STIG asks for at least 1024000 KB, while the Tenable audit checked for 5120000 KB, so I set the higher value to satisfy both.
* Doing the first fix by hand before scripting it made the scripts easier to write, because I could see which registry value the audit was reading.
* Several of these settings support threat hunting directly. WN11-CC-000066 is what puts full command lines into process creation events, which is the kind of evidence I relied on in my threat hunt reports.

## Tools

Microsoft Azure, Tenable Vulnerability Management, PowerShell 5.1, Group Policy Editor.

---

*This work was done on a lab VM created for the Log(N) Pacific Cyber Range. No production systems were involved.*
