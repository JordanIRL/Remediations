# Remove Microsoft Teams

Remove matching Windows installations across the device and individual profiles, including copies installed by Intune. [Packwright](https://github.com/JordanIRL/packwright) generated these scripts from Microsoft Teams 26334.1708.5530.6563. There is no version threshold.

> [!WARNING]
> This is a device-wide removal. It can affect active calls and meetings and remove the provisioned copy that Windows uses for new profiles. Confirm users have another way to join meetings before the pilot.

[Detection script](Detect.ps1) · [Remediation script](Remediate.ps1) · [Licence](LICENSE)

## What it detects

Targets the **MSTeams** MSIX package across user accounts and the matching provisioned package. The package has no classic Teams EXE or MSI rules. The Teams Machine-Wide Installer, Teams Meeting Add-in and separately named VDI plug-ins are outside its scope.

Detection checks the package name in the all-users inventory and the display name in the online provisioning inventory. It can count a single Teams version twice if both inventories contain it. The count does not represent the number of people using Teams.

## What changes

- **Existing users.** The script asks Windows to remove the matching package for all users. If that request fails, it can retry for individual users identified in the package registration.
- **New users.** It also removes matching provisioning from the online Windows image. Check required app assignments or other automation that could restore it.
- **Verification.** Both inventories are scanned again. Entries where every reported user state is pending removal can be skipped. The script does not check for active meetings.

The MSIX removal runs as SYSTEM. It does not depend on the temporary user task used for desktop EXE installations.

## Pilot in Intune

1. Review required app deployments and exclusions to avoid a reinstall cycle. Upload [Detect.ps1](Detect.ps1) alone to a test group. Include a device where the application should stay absent.
2. Review matches and scan warnings. Add [Remediate.ps1](Remediate.ps1) from the same package version when ready. Schedule disruptive changes during a maintenance window.
3. Review the output and run detection again. Review both user registrations and provisioning, including on shared devices.

| Intune setting | Value |
| --- | --- |
| Run using the logged-on credentials | No · SYSTEM |
| Run in 64-bit PowerShell | Yes |
| Enforce script signature check | No for the supplied unsigned files. Follow your organisation's signing policy. |

Detection returns `1` for a match, `0` for no match in the locations checked and `2` for a recorded scan problem without a match or invalid context. Only `1` triggers remediation. A nonzero remediation exit code needs investigation.

## Verification and recovery

Check the installed and provisioned lists separately. Recheck after pending removals settle. Verify that required meeting access still works and test a new profile if preventing automatic registration is part of the rollout.

To recover, remove the assignment first. Redeploy the approved Teams client, restore provisioning for new profiles if required, and test sign-in and meeting access with existing and new users. The package has no automatic rollback.

<details>
<summary><strong>Logs and privacy</strong></summary>

- Device log — `%ProgramData%\Microsoft\IntuneManagementExtension\Logs\Packwright-Remove-Teams.log`
- Profile log — `%LOCALAPPDATA%\Packwright\Logs\Packwright-Remove-Teams.log`

Local logs can include profile paths, account identifiers and uninstall arguments. Errors in Intune can include user security identifiers and paths. Review your organisation's data handling requirements and keep identifiable diagnostics and publishing results private.

</details>

<details>
<summary><strong>Why are the scripts large?</strong></summary>

Both scripts include discovery code so each can check device state independently. This Packwright template includes desktop installer and user-task functions, but only MSIX rules are configured here. The scripts contain no installer binaries.

</details>

<details>
<summary><strong>Optional publishing helper</strong></summary>

Manual upload needs only the two endpoint scripts. The [publishing helper](https://github.com/JordanIRL/Remediations/blob/microsoft-teams-v1.0.0/remediations/app-removal/microsoft-teams/Publish-Remediation.ps1) is available separately. Keep it alongside both scripts from the same release and run it only on an administrator's workstation. It uses Microsoft.Graph.Authentication 2.34.0 or later and requests delegated `DeviceManagementScripts.ReadWrite.All`.

Check the tenant before publishing. Without an update ID the helper creates an unassigned package. It can overwrite the first accessible update ID without checking the display name, retaining existing assignments. Missing or malformed IDs can create a new package. Keep `Publish-Result.json` private.

</details>

## Validation

Offline tests used simulated MSIX inventories and mocked removal commands. They covered installed, provisioned, combined, absent and pending-removal states plus per-user fallback. Live Intune deployment and removal remain unverified.

[Microsoft Teams removal guidance](https://learn.microsoft.com/en-us/microsoftteams/teams-client-uninstall) · [Deployment guide](https://github.com/JordanIRL/Remediations/blob/main/docs/deployment.md) · [Microsoft Intune Remediations](https://learn.microsoft.com/en-us/intune/device-management/tools/deploy-remediations)
