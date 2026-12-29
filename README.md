<p align="center">
  <img src="./docs/banner.svg" width="100%" alt="Remediations — PowerShell scripts for Microsoft Intune">
</p>

<p align="center">
  <a href="docs/deployment.md"><strong>Deploy</strong></a> &nbsp; · &nbsp;
  <a href="CONTRIBUTING.md"><strong>Contribute</strong></a> &nbsp; · &nbsp;
  <a href="https://github.com/JordanIRL/Remediations/issues/new?template=request.yml"><strong>Request a script</strong></a>
</p>

## Script library

Community PowerShell scripts for Windows devices managed with Microsoft Intune. Select a package to review its scope, side effects and recovery steps.

<!-- catalog:start -->

| Package | Impact | Release |
| --- | --- | --- |
| **[Remove Citrix Workspace](remediations/app-removal/citrix-workspace)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Closes sessions and removes plug-ins | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/citrix-workspace-v1.0.0/citrix-workspace-v1.0.0.zip) |

<!-- catalog:end -->

Each ZIP includes the endpoint scripts, guide and licence. Publishing tools are separate. [All releases ↗](https://github.com/JordanIRL/Remediations/releases)

## Start with detection

1. **Review the scope.** Check the target apps, affected users and known limitations in the package guide.
2. **Pilot `Detect.ps1` on its own.** Compare the results with the devices you expected to match.
3. **Add `Remediate.ps1` when ready.** Confirm the result in your pilot group before wider deployment.

[Configure Intune and interpret results →](docs/deployment.md)

---

Found an issue? [Report it here](https://github.com/JordanIRL/Remediations/issues/new?template=report.yml). Remove user, device and tenant details from examples before posting.
