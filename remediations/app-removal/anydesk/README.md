# Remove AnyDesk

Remove matching Windows installations across the device and individual profiles, including copies installed by Intune. [Packwright](https://github.com/JordanIRL/packwright) generated these scripts from AnyDesk 9.8. There is no version threshold.

> [!WARNING]
> An active AnyDesk session can disconnect before the uninstall completes. Confirm that a second management or support channel works before assigning this package.

[Detection script](Detect.ps1) · [Remediation script](Remediate.ps1) · [Licence](LICENSE)

## What it detects

Matches **AnyDesk** entries from AnyDesk Software. Custom-branded or portable clients without a matching registration can escape detection. This is an application removal package, not an inventory of remote access tools.

Detection checks visible Installed apps entries in both registry views. It skips hidden components and child entries. It can temporarily load offline user registry hives. Missing hives can be skipped. This build has no Store or MSIX targets.

## What changes

The script can forcibly close `AnyDesk.exe` before uninstalling. A machine-wide match can affect other sessions and processes with the same name. It can also stop processes running from the detected installation folder, including those sharing the folder, even if the uninstaller later fails.

The script uses Windows Installer or the registered uninstaller. Per-user removal runs through a temporary task as the signed-in, non-elevated profile owner. After a successful profile uninstall, it can remove matching app folders, shortcuts and startup entries. Back up any data you need to keep.

## Pilot in Intune

1. Review required app deployments and exclusions to avoid a reinstall cycle. Upload [Detect.ps1](Detect.ps1) alone to a test group. Include a device where the application should stay absent.
2. Review matches and scan warnings. Add [Remediate.ps1](Remediate.ps1) from the same package version when ready. Schedule disruptive changes during a maintenance window.
3. Review the output and run detection again. If a profile is pending, repeat while its owner is signed in.

| Intune setting | Value |
| --- | --- |
| Run using the logged-on credentials | No · SYSTEM |
| Run in 64-bit PowerShell | Yes |
| Enforce script signature check | No for the supplied unsigned files. Follow your organisation's signing policy. |

Detection returns `1` for a match, `0` for no match in the locations checked and `2` for a recorded scan problem without a match or invalid context. Only `1` triggers remediation. A nonzero remediation exit code needs investigation.

## Verification and recovery

Check Installed apps and confirm the intended support channel still works. A clean result cannot rule out a portable executable or an unrecognised client.

To recover, remove the assignment first. Use a separate management channel to reinstall the approved client and verify remote support access. The package has no automatic rollback.

<details>
<summary><strong>Logs and privacy</strong></summary>

- Device log — `%ProgramData%\Microsoft\IntuneManagementExtension\Logs\Packwright-Remove-AnyDesk.log`
- Profile log — `%LOCALAPPDATA%\Packwright\Logs\Packwright-Remove-AnyDesk.log`

Local logs can include profile paths, account identifiers and uninstall arguments. Errors in Intune can include user security identifiers and paths. Review your organisation's data handling requirements and keep identifiable diagnostics and publishing results private.

</details>

<details>
<summary><strong>Why are the scripts large?</strong></summary>

The endpoint scripts are self-contained. They repeat discovery logic so that removal can check the device before and after each run. The remediation also handles permissions, user tasks, timeouts, retries and cleanup. The general template includes unused MSIX functions. The scripts contain no installer binaries.

</details>

<details>
<summary><strong>Optional publishing helper</strong></summary>

Manual upload needs only the two endpoint scripts. The [publishing helper](https://github.com/JordanIRL/Remediations/blob/anydesk-v1.0.0/remediations/app-removal/anydesk/Publish-Remediation.ps1) is available separately. Keep it alongside both scripts from the same release and run it only on an administrator's workstation. It uses Microsoft.Graph.Authentication 2.34.0 or later and requests delegated `DeviceManagementScripts.ReadWrite.All`.

Check the tenant before publishing. Without an update ID the helper creates an unassigned package. It can overwrite the first accessible update ID without checking the display name, retaining existing assignments. Missing or malformed IDs can create a new package. Keep `Publish-Result.json` private.

</details>

## Validation

Offline checks covered PowerShell syntax and simulated registry matches, including a different publisher and a hidden entry. Live Intune deployment, end-to-end removal and recovery remain unverified.

[Deployment guide](https://github.com/JordanIRL/Remediations/blob/main/docs/deployment.md) · [Microsoft Intune Remediations](https://learn.microsoft.com/en-us/intune/device-management/tools/deploy-remediations)
