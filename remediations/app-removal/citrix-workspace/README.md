# Remove Citrix Workspace

Removes matching Windows installations across the PC and individual user profiles, including copies installed by Intune. The scripts were generated with [Packwright](https://github.com/JordanIRL/packwright) from Workspace 26.10.0. There is no minimum or maximum version filter.

> [!WARNING]
> **This can disconnect active Citrix sessions without a prompt.** The script forcibly closes processes, removes plug-ins even when Workspace is absent and can delete registry settings. Use a maintenance window. Exclude devices that still require these products.

[Detection script](Detect.ps1) · [Remediation script](Remediate.ps1) · [Licence](LICENSE)

## What triggers removal

Each product below is an independent target. A machine with only Zoom VDI Plugin Management can trigger removal. If Workspace fails to uninstall, the script can continue with the other products.

- Citrix Workspace
- Citrix Secure Access Endpoint Analysis
- Zoom VDI Plugin Management
- Microsoft Teams VDI Citrix plugin
- Citrix Browser Content Redirection Plug-in

The scripts look for visible Installed apps entries in both registry views. They check names and publishers, with additional matches by MSI product and upgrade codes. Hidden components and child entries are skipped. Legacy Citrix Receiver and Store/MSIX installations are outside the configured targets.

Version matching depends on the registration format, and removal requires a working silent uninstaller. Older and newer registrations can be targeted in the same scan.

## Before you assign it

1. Check for required app deployments that could reinstall Workspace. Record the installers and settings needed to restore any affected products.
2. Upload [Detect.ps1](Detect.ps1) alone to a test group. Look for plug-in-only matches and check shared PCs for other users' installations.
3. When you accept the impact, add [Remediate.ps1](Remediate.ps1) to the pilot. Use the same execution settings for both scripts.

| Intune setting | Value |
| --- | --- |
| Run using the logged-on credentials | No · SYSTEM |
| Run in 64-bit PowerShell | Yes |
| Enforce script signature check | No for the supplied unsigned files. Follow your organisation's signing policy. |

### What changes on a device

- **Processes.** The machine-wide removal can close `SelfService`, `Receiver`, `CDViewer`, `wfica32`, `wfcrun32`, `AuthManSvr`, `Concentr` and `CitrixWorkspaceBrowser` across sessions. A matching process name or a shared installation folder can also affect other applications. Processes can close even if the uninstaller later fails.
- **Profiles.** Detection can temporarily load offline `NTUSER.DAT` files. Profile removal uses a temporary scheduled task running as the signed-in, non-elevated profile owner. Run it again while the user is signed in if removal is pending.
- **Cleanup.** The script can remove matching profile folders, shortcuts and startup entries. After machine removal it can delete `HKLM\SOFTWARE\Citrix` when the key has no subkeys, even if it still contains values.

## Verify the result

Check Installed apps and run detection again. Verify any Citrix-dependent workflows that must remain available. On a shared machine, include signed-out profiles in the follow-up.

| Exit | Detection | Remediation |
| --- | --- | --- |
| `0` | No match in the locations checked | No recorded failures or remaining matches |
| `1` | At least one target found, possibly with scan warnings | Failed, pending or incomplete removal |
| `2` | No confirmed match with a recorded scan problem, or invalid context | Execution context blocked |

Some profiles with a missing registry hive can be skipped without a warning. A clean detection result cannot prove every file or profile is clean. To recover, remove the assignment first, then reinstall required apps and restore configuration from your own records. There is no automatic rollback.

<details>
<summary><strong>Logs and privacy</strong></summary>

- Device log — `%ProgramData%\Microsoft\IntuneManagementExtension\Logs\Packwright-Remove-CitrixWorkspace.log`
- Profile log — `%LOCALAPPDATA%\Packwright\Logs\Packwright-Remove-CitrixWorkspace.log`

The scripts can record account identifiers, profile paths and uninstall arguments locally. Intune output can include user security identifiers and paths on errors. Review your data handling requirements before deployment. Keep logs, screenshots and publishing results private.

</details>

<details>
<summary><strong>Why is Remediate.ps1 about 95 KiB?</strong></summary>

Both files are self-contained. They share 534 lines of discovery logic so remediation can check the machine again before and after uninstalling. The removal script also handles uninstall permissions, per-user tasks, retries, timeouts, cleanup and logging. Packwright's general template includes some unused functions, including MSIX support with no configured targets. Neither endpoint script contains an installer or needs Graph credentials.

</details>

<details>
<summary><strong>Optional publishing helper</strong></summary>

The [publishing helper](https://github.com/JordanIRL/Remediations/blob/main/remediations/app-removal/citrix-workspace/Publish-Remediation.ps1) is available in the source folder only. Keep all three PowerShell files from the same revision together. Run the helper on an administrator's workstation with Microsoft.Graph.Authentication 2.34.0 or later. It requests delegated `DeviceManagementScripts.ReadWrite.All` and uses Microsoft Graph beta.

Without an update ID, it creates an unassigned remediation. Check the tenant before signing in. The helper accepts the first accessible update ID without checking the remediation name, replaces the scripts and settings, and leaves existing assignments in place. A missing or malformed ID can create a new package. Verify the target independently before using this option. Keep `Publish-Result.json` private.

</details>

## Validation

Offline checks covered detection and simulated uninstall attempts for older and newer registrations. Live Intune execution, real per-user tasks and successful removal across all releases remain unverified.

[Microsoft Intune Remediations](https://learn.microsoft.com/en-us/intune/device-management/tools/deploy-remediations) · [Citrix Workspace installation and removal](https://docs.citrix.com/us/en/citrix-workspace-app-for-windows/2610/install.html)
