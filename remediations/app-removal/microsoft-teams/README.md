# Remove Microsoft Teams

[Packwright](https://github.com/JordanIRL/packwright) generated these scripts from **Teams 26334.1708.5530.6563**. Package **v2.0.0** targets all matching versions, including installations deployed by Intune.

> [!WARNING]
> This is a device-wide removal. It can affect active calls and meetings and remove the provisioned copy that Windows uses for new profiles. Confirm users have another way to join meetings before the pilot.

[Detection script](Detect.ps1) · [Remediation script](Remediate.ps1) · [Licence](LICENSE)

## What it detects

- **Installed and provisioned MSIX packages** — `MSTeams`.

The package has no classic Teams EXE or MSI rules. The Teams Machine-Wide Installer, Teams Meeting Add-in and separately named VDI plug-ins are outside its scope.

The script checks installed packages for all users and the provisioning list for new profiles. It can count the same version in both places. No desktop EXE or MSI registration triggers removal.

## What changes

The script can forcibly close `ms-teams.exe`, `ms-teamsupdate.exe`, `msteams_autostarter.exe`, `Teams.exe`. A device-wide removal can affect other sessions.

Processes running from a matching installation folder can also be stopped, even if removal later fails.

For MSIX, SYSTEM requests removal for all users and removes matching provisioning for new users. Windows can report pending removals until the next sign-in. Check both inventories independently.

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

Check the installed and provisioned lists separately. Recheck after pending removals settle. Verify that required meeting access still works and test a new profile if preventing automatic registration is part of the rollout.

To recover, remove the assignment first. Redeploy the approved Teams client, restore provisioning for new profiles if required, and test sign-in and meeting access with existing and new users. The package has no automatic rollback.

<details>
<summary><strong>Logs and privacy</strong></summary>

- Device log — `%ProgramData%\Microsoft\IntuneManagementExtension\Logs\Packwright-Remove-Teams.log`

Local logs can include profile paths, account identifiers and uninstall arguments. Errors in Intune can include user security identifiers and paths. Keep identifiable diagnostics and publishing results private.

</details>

<details>
<summary><strong>Why are the scripts large?</strong></summary>

Both endpoint scripts run independently. They include the same discovery logic so the remediation can check the device again. The shared template also handles permissions, profile tasks, MSIX, timeouts, retries and cleanup. It includes no installer binaries.

</details>

<details>
<summary><strong>Optional publishing helper</strong></summary>

Manual upload needs only the two endpoint scripts. The separate [publishing helper](https://github.com/JordanIRL/Remediations/blob/microsoft-teams-v2.0.0/remediations/app-removal/microsoft-teams/Publish-Remediation.ps1) uses the Intune display name **Remove Teams**. Keep it alongside both scripts from this release and run it only on an administrator's workstation. It uses Microsoft.Graph.Authentication 2.34.0 or later and requests delegated `DeviceManagementScripts.ReadWrite.All`.

Check the tenant, target ID and existing assignments first. The helper can overwrite the first accessible update ID without comparing display names. Existing assignments remain active. Missing, malformed or unmatched IDs can create an unassigned package. Keep `Publish-Result.json` private.

</details>

## Validation

Offline checks covered PowerShell syntax, a clean scan, a simulated scan failure and matching registrations. MSIX tests simulated installed and provisioned copies, removal requests and a rescan. Live Intune deployment, end-to-end removal and recovery remain unverified.

[Deployment guide](https://github.com/JordanIRL/Remediations/blob/main/docs/deployment.md) · [Microsoft Intune Remediations](https://learn.microsoft.com/en-us/intune/device-management/tools/deploy-remediations)
