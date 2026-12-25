<div align="center">

# PowerShell Admin Scripts

**Ten standalone scripts for setting up, cleaning, auditing and locking down Windows PCs.**

![PowerShell 5.1](https://img.shields.io/badge/Windows%20PowerShell-5.1-2b88d8?style=flat-square)
![Windows 10 and 11](https://img.shields.io/badge/Windows-10%20%7C%2011%20%7C%20Server-0f6cbd?style=flat-square)
![Scripts: 10](https://img.shields.io/badge/scripts-10-3ddc84?style=flat-square)

### [Watch the video](https://fusioncodeninja.github.io/powershell/)

</div>

Each script is a single file with no modules to install. Download the one you need, read the help at
the top, and run it from an elevated PowerShell window.

## The scripts

### Security

| Script | What it does | Changes the PC? |
|---|---|---|
| [`Get-SecurityReport.ps1`](Security/Get-SecurityReport.ps1) | Audits ports, logons, processes, services and about 35 security settings, then writes an HTML report with recommended fixes. | **No.** Read-only. |
| [`Invoke-WindowsHardening.ps1`](Security/Invoke-WindowsHardening.ps1) | Applies about 20 hardening changes (firewall, Defender, UAC, SMBv1, LLMNR, NetBIOS and more) and writes a scored HTML report. | **Yes, a lot.** No undo. For standalone PCs. |
| [`Set-BrowserSecurityPolicy.ps1`](Security/Set-BrowserSecurityPolicy.ps1) | Deletes saved browser passwords and sets strict policies for Chrome, Edge and Firefox. | **Yes.** Deletes passwords and turns JavaScript off. |

### Debloat

| Script | What it does | Changes the PC? |
|---|---|---|
| [`Remove-Windows11Bloatware.ps1`](Debloat/Remove-Windows11Bloatware.ps1) | Menu of 37 preinstalled app groups to remove, including Copilot, OneDrive and Edge. | **Yes.** Removed apps are hard to get back. |
| [`Remove-Windows10Bloatware.ps1`](Debloat/Remove-Windows10Bloatware.ps1) | Removes about 50 preinstalled apps with DISM, with or without OneDrive. | **Yes.** Edit the app list first. |

### Maintenance

| Script | What it does | Changes the PC? |
|---|---|---|
| [`Invoke-DiskCleanup.ps1`](Maintenance/Invoke-DiskCleanup.ps1) | Clears Windows Update cache, temp folders, caches and the Recycle Bin. Run everything, or pick tasks with switches. | **Yes.** Deletes files. |
| [`Get-SoftwareUpdates.ps1`](Maintenance/Get-SoftwareUpdates.ps1) | Downloads the newest Notepad++, Chrome and Firefox installers to the Desktop. | No. Downloads only. |
| [`Set-GoogleTimeSync.ps1`](Maintenance/Set-GoogleTimeSync.ps1) | Sets the Eastern time zone and syncs the clock with `time.google.com`. | Yes. Time settings. |

### Deployment

| Script | What it does | Changes the PC? |
|---|---|---|
| [`Install-RsatTools.ps1`](Deployment/Install-RsatTools.ps1) | Installs RSAT features from the command line, a JSON file or a menu, with retries and a log. | Yes. Installs Windows features. |
| [`Install-FSLogixProfileShare.ps1`](Deployment/Install-FSLogixProfileShare.ps1) | Creates an FSLogix profile share and the Group Policy that turns on profile containers. | **Yes.** Creates a share and a domain-linked GPO. |

## How to run one

1. Open the script here on GitHub and use **Download raw file**, or clone the repo.

2. Read its help. Every script says what it changes and what to watch out for:

   ```powershell
   Get-Help .\Security\Get-SecurityReport.ps1 -Full
   ```

3. Open PowerShell **as Administrator** and run it:

   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   .\Security\Get-SecurityReport.ps1
   ```

`Set-ExecutionPolicy -Scope Process` only affects that one PowerShell window.

## Before you run anything

- **Read the script first.** Several of these delete data or change security settings, and most have no undo.
- **Try it on a test machine or a VM**, not on the PC you depend on.
- **Back up first.** A restore point at the least, a full backup for the hardening and debloat scripts.
- **Start with `Get-SecurityReport.ps1`.** It is the only one that changes nothing, and it shows you what the others would fix.

A good first run on a new PC: the security report, then the debloat script for your Windows version,
then disk cleanup.

## Requirements

- Windows 10, Windows 11 or Windows Server 2016 and later
- Windows PowerShell 5.1, which is built in. PowerShell 7 is not supported by every script yet.
- An administrator account

## How these were checked

All ten scripts parse without errors in Windows PowerShell 5.1. `Get-SecurityReport.ps1` was run end to
end on Windows Server 2022. The others change the system, and have not all been re-run on every
Windows version after the last tidy-up, so treat them as you would any admin script from the internet:
read, test, then use.

Found a problem? [Open an issue](../../issues).

## Licence

These scripts are under the [MIT licence](LICENSE). Use them, change them, share them.

## Disclaimer

These scripts are provided as they are, with no warranty. You are responsible for what they do on your
machines.

---

<div align="center">
<sub>Made by <a href="https://linderfusion.net">LinderFusion Tech</a></sub>
</div>
