# Remove Acrobat Reader

[Packwright](https://github.com/JordanIRL/packwright) generated these scripts from **Acrobat Reader 26.003.22210**. Package **v2.0.0** targets all matching versions, including installations deployed by Intune.

> [!WARNING]
> The previous package matched one MSI code. This release adds Reader name and publisher rules, so it can also match other installations. Confirm the licence and product before removal.
>
> This script can affect licensed Acrobat on a shared installation. Exclude devices that need it. Save open PDFs and forms before the pilot.

[Detection script](Detect.ps1) · [Remediation script](Remediate.ps1) · [Licence](LICENSE)

## What it detects

- **Installed apps** — `Adobe Acrobat Reader`, `Acrobat Reader`, `Adobe Acrobat Reader DC`, `Acrobat Reader DC`, `Adobe Reader`.
- **Publisher examples** — `Adobe`, `Adobe Systems`.
- **Independent MSI matches** — `{AC76BA86-1033-FF00-7760-BC15014EA700}`. A matching Windows Installer code can trigger removal regardless of the product name or publisher.

[Adobe’s unified Windows installer](https://helpx.adobe.com/acrobat/desktop/get-started/access-the-app/acrobat-unified-installer-windows-overview.html) can provide Reader or Acrobat based on licensing and sign-in. A matching MSI code can therefore affect licensed Acrobat.

The scan checks visible uninstall registrations in both registry views for the computer, SYSTEM and individual profiles. Name rules accept common version and architecture suffixes. Hidden components and child registrations are skipped. If the publisher is missing, the name rule needs supporting evidence such as a matching signed installer. Offline profiles can be mounted temporarily. Missing profile folders or registry hives can be skipped. There is no MSIX target.

## What changes

The script can forcibly close `AcroRd32.exe`, `Acrobat.exe`. A device-wide removal can affect other sessions.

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

Check both the name matches and MSI registration. Test licensed editing and signing workflows. To recover, remove the assignment and reinstall the appropriate licensed edition or approved Reader version.

<details>
<summary><strong>Logs and privacy</strong></summary>

- Device log — `%ProgramData%\Microsoft\IntuneManagementExtension\Logs\Packwright-Remove-AcrobatReader.log`
- Profile log — `%LOCALAPPDATA%\Packwright\Logs\Packwright-Remove-AcrobatReader.log`

Local logs can include profile paths, account identifiers and uninstall arguments. Errors in Intune can include user security identifiers and paths. Keep identifiable diagnostics and publishing results private.

</details>

<details>
<summary><strong>Why are the scripts large?</strong></summary>

Both endpoint scripts run independently. They include the same discovery logic so the remediation can check the device again. The shared template also handles permissions, profile tasks, MSIX, timeouts, retries and cleanup. It includes no installer binaries.

</details>

<details>
<summary><strong>Optional publishing helper</strong></summary>

Manual upload needs only the two endpoint scripts. The separate [publishing helper](https://github.com/JordanIRL/Remediations/blob/acrobat-reader-v2.0.0/remediations/app-removal/acrobat-reader/Publish-Remediation.ps1) uses the Intune display name **Remove Acrobat Reader**. Keep it alongside both scripts from this release and run it only on an administrator's workstation. It uses Microsoft.Graph.Authentication 2.34.0 or later and requests delegated `DeviceManagementScripts.ReadWrite.All`.

Check the tenant, target ID and existing assignments first. The helper can overwrite the first accessible update ID without comparing display names. Existing assignments remain active. Missing, malformed or unmatched IDs can create an unassigned package. Keep `Publish-Result.json` private.

</details>

## Validation

Offline checks covered PowerShell syntax, a clean scan, a simulated scan failure and matching registrations. Profile tests simulated signed-out deferral, signed-in detection, rejection of an elevated uninstall, a mocked uninstall as the owner and a rescan. Live Intune deployment, end-to-end removal and recovery remain unverified.

[Deployment guide](https://github.com/JordanIRL/Remediations/blob/main/docs/deployment.md) · [Microsoft Intune Remediations](https://learn.microsoft.com/en-us/intune/device-management/tools/deploy-remediations)
