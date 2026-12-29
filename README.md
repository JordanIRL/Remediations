<p align="center">
  <img src="./docs/banner.svg" width="100%" alt="Remediations — PowerShell scripts for Microsoft Intune">
</p>

<p align="center">
  <a href="docs/deployment.md"><strong>Deployment guide</strong></a> &nbsp; · &nbsp;
  <a href="CONTRIBUTING.md"><strong>Add a script</strong></a> &nbsp; · &nbsp;
  <a href="https://github.com/JordanIRL/Remediations/issues/new?template=request.yml"><strong>Request a remediation</strong></a>
</p>

## Script library

Community PowerShell scripts for managing Windows devices with Microsoft Intune. Open a package to review what it detects, what changes and how to verify the result.

<!-- catalog:start -->

| Package | Category | Impact | Download |
| --- | --- | --- | --- |
| **[Remove Citrix Workspace](remediations/app-removal/citrix-workspace)** | App removal | Closes sessions and removes plug-ins | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/citrix-workspace-v1.0.0/citrix-workspace-v1.0.0.zip) |

<!-- catalog:end -->

Each ZIP contains the endpoint scripts, package guide and licence. Optional publishing tools stay in the source folder. [All releases ↗](https://github.com/JordanIRL/Remediations/releases)

## Start with detection

1. **Review the scope.** Check the target apps, affected users and known limitations in the package guide.
2. **Pilot `Detect.ps1` on its own.** Compare the results with the devices you expected to match.
3. **Add `Remediate.ps1` when ready.** Use a small test group and confirm the outcome before expanding the assignment.

[Configure Intune and interpret results →](docs/deployment.md)

---

Found an issue? [Report it here](https://github.com/JordanIRL/Remediations/issues/new?template=report.yml). Remove user, device and tenant details from examples before posting.
