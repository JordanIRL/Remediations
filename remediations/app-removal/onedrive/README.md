# Remove Microsoft OneDrive

[Packwright](https://github.com/JordanIRL/packwright) generated these scripts from **OneDrive 26.218.1108.0006**. Package **v2.0.0** targets all matching versions, including installations deployed by Intune.

> [!WARNING]
> Pause the rollout if files have pending uploads or sync errors. Confirm important changes are stored safely and users have a way to reach required online-only files before the client closes.

[Detection script](Detect.ps1) · [Remediation script](Remediate.ps1) · [Licence](LICENSE)

## What it detects

- **Installed apps** — `OneDrive`.
- **Publisher examples** — `Microsoft`.

Matches **Microsoft OneDrive** or **OneDrive** from Microsoft. This package targets sync client registrations. It does not check sync health, file availability or the contents of cloud storage. Some built-in versions may have different removal options. See [Microsoft’s OneDrive guidance](https://support.microsoft.com/en-us/onedrive/turn-off-disable-or-uninstall-onedrive).

The scan checks visible uninstall registrations in both registry views for the computer, SYSTEM and individual profiles. Name rules accept common version and architecture suffixes. Hidden components and child registrations are skipped. If the publisher is missing, the name rule needs supporting evidence such as a matching signed installer. Offline profiles can be mounted temporarily. Missing profile folders or registry hives can be skipped. There is no MSIX target.

## What changes

The script can forcibly close `OneDrive.exe`. A device-wide removal can affect other sessions.

Processes running from a matching installation folder can also be stopped, even if removal later fails.

For desktop copies, the script uses Windows Installer or a silent uninstall command. A missing silent command or a machine uninstaller that fails the file protection checks can leave a detected copy in place.

A temporary task runs a per-user uninstall as the signed-in, non-elevated owner. If the owner is signed out, rerun while they are signed in. After a successful profile uninstall and rescan, the script can delete matching app folders, shortcuts and startup entries. Back up files kept in the installation folder.

## Pilot in Intune

1. Check for required deployments that could reinstall the app. Upload [Detect.ps1](Detect.ps1) alone to a test group. Include a device you expect to stay unchanged.
2. Review the matched applications and any scan warnings. Add [Remediate.ps1](Remediate.ps1) from the same package version during a maintenance window.
3. Review the output and run detection again before expanding the assignment.

| Intune setting | Value |
| --- | --- |
| Run using the logged-on credentials | No · SYSTEM |
| Run in 64-bit PowerShell | Yes |
| Enforce script signature check | No for the supplied unsigned files. Follow your organisation's signing policy. |

Detection returns `1` for a match, `0` for no match in the locations checked and `2` for a recorded scan problem without a match or invalid context. Only `1` triggers remediation. Investigate nonzero remediation results, including pending removals and cleanup failures.

## Verification and recovery

Check each intended user registration. Confirm access to the required files and review workflows that relied on folder synchronisation. A clean detection result cannot prove that documents were synchronised.

To recover, remove the assignment first. Redeploy the approved OneDrive client, reconnect accounts and verify the expected folders and sync status. The package has no automatic rollback.

<details>
<summary><strong>Logs and privacy</strong></summary>

- Device log — `%ProgramData%\Microsoft\IntuneManagementExtension\Logs\Packwright-Remove-OneDrive.log`
- Profile log — `%LOCALAPPDATA%\Packwright\Logs\Packwright-Remove-OneDrive.log`

Local logs can include profile paths, account identifiers and uninstall arguments. Errors in Intune can include user security identifiers and paths. Keep identifiable diagnostics and publishing results private.

</details>

<details>
<summary><strong>Why are the scripts large?</strong></summary>

Both endpoint scripts run independently. They include the same discovery logic so the remediation can check the device again. The shared template also handles permissions, profile tasks, MSIX, timeouts, retries and cleanup. It includes no installer binaries.

</details>

<details>
<summary><strong>Optional publishing helper</strong></summary>

Manual upload needs only the two endpoint scripts. The separate [publishing helper](https://github.com/JordanIRL/Remediations/blob/onedrive-v2.0.0/remediations/app-removal/onedrive/Publish-Remediation.ps1) uses the Intune display name **Remove OneDrive**. Keep it alongside both scripts from this release and run it only on an administrator's workstation. It uses Microsoft.Graph.Authentication 2.34.0 or later and requests delegated `DeviceManagementScripts.ReadWrite.All`.

Check the tenant, target ID and existing assignments first. The helper can overwrite the first accessible update ID without comparing display names. Existing assignments remain active. Missing, malformed or unmatched IDs can create an unassigned package. Keep `Publish-Result.json` private.

</details>

## Validation

Offline checks covered PowerShell syntax, a clean scan, a simulated scan failure and matching registrations. Profile tests simulated signed-out deferral, signed-in detection, rejection of an elevated uninstall, a mocked uninstall as the owner and a rescan. Live Intune deployment, end-to-end removal and recovery remain unverified.

[Deployment guide](https://github.com/JordanIRL/Remediations/blob/main/docs/deployment.md) · [Microsoft Intune Remediations](https://learn.microsoft.com/en-us/intune/device-management/tools/deploy-remediations)
