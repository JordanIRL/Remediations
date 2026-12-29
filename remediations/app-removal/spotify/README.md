# Remove Spotify

Remove matching Windows installations across the device and individual profiles, including copies installed by Intune. [Packwright](https://github.com/JordanIRL/packwright) generated these scripts from Spotify 1.3.14.3042. There is no version threshold.

> [!WARNING]
> The script can close Spotify during playback. Check whether devices have the desktop installer, a Store package or both before choosing a pilot group.

[Detection script](Detect.ps1) · [Remediation script](Remediate.ps1) · [Licence](LICENSE)

## What it detects

Matches **Spotify** desktop registrations with a recognised Spotify publisher. The Microsoft Store package is outside the configured targets. A device with only the Store app can return a clean result.

Detection checks visible Installed apps entries in both registry views. It skips hidden components and child entries. It can temporarily load offline user registry hives. Missing hives can be skipped. This build has no Store or MSIX targets.

## What changes

The script can forcibly close `Spotify.exe` before uninstalling. A machine-wide match can affect other sessions and processes with the same name. The script can stop processes running from the detected installation folder, including those sharing the folder, even if the uninstaller later fails.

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

Check the desktop uninstall entries for each targeted profile. Review Store installations separately. This package does not check account status or playlists.

To recover, remove the assignment first. Reinstall the approved Spotify desktop app and confirm playback and sign-in. The package has no automatic rollback.

<details>
<summary><strong>Logs and privacy</strong></summary>

- Device log — `%ProgramData%\Microsoft\IntuneManagementExtension\Logs\Packwright-Remove-Spotify.log`
- Profile log — `%LOCALAPPDATA%\Packwright\Logs\Packwright-Remove-Spotify.log`

Local logs can include profile paths, account identifiers and uninstall arguments. Errors in Intune can include user security identifiers and paths. Review your organisation's data handling requirements and keep identifiable diagnostics and publishing results private.

</details>

<details>
<summary><strong>Why are the scripts large?</strong></summary>

The endpoint scripts are self-contained. They repeat discovery logic so that removal can check the device before and after each run. The remediation also handles permissions, user tasks, timeouts, retries and cleanup. The general template includes unused MSIX functions. The scripts contain no installer binaries.

</details>

<details>
<summary><strong>Optional publishing helper</strong></summary>

Manual upload needs only the two endpoint scripts. The [publishing helper](https://github.com/JordanIRL/Remediations/blob/spotify-v1.0.0/remediations/app-removal/spotify/Publish-Remediation.ps1) is available separately. Keep it alongside both scripts from the same release and run it only on an administrator's workstation. It uses Microsoft.Graph.Authentication 2.34.0 or later and requests delegated `DeviceManagementScripts.ReadWrite.All`.

Check the tenant before publishing. Without an update ID the helper creates an unassigned package. It can overwrite the first accessible update ID without checking the display name, retaining existing assignments. Missing or malformed IDs can create a new package. Keep `Publish-Result.json` private.

</details>

## Validation

Offline checks covered PowerShell syntax and simulated registry matches, signed-out profiles, user-context uninstall requests and a rescan with a mocked uninstaller. Live Intune deployment, end-to-end removal and recovery remain unverified.

[Deployment guide](https://github.com/JordanIRL/Remediations/blob/main/docs/deployment.md) · [Microsoft Intune Remediations](https://learn.microsoft.com/en-us/intune/device-management/tools/deploy-remediations)
