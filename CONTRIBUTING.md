# Add a remediation

[Back to the library](README.md)

Choose one outcome for each package. Use an existing category when it fits, or add a new folder for a different kind of work. For example, an app uninstall belongs in `app-removal`, while a printer repair could live in `printing`.

## 1. Create a package

Use `remediations/<category>/<package-id>/`. Choose lowercase names separated by hyphens. The package ID must be unique across the library because it also names release assets. Keep the ID stable when changing versions.

| File | Purpose |
| --- | --- |
| `manifest.json` | Catalogue entry, execution context and package version |
| `README.md` | Scope, effects, pilot steps, exit codes, verification, limitations, recovery and privacy |
| `Detect.ps1` | Standalone detection script |
| `Remediate.ps1` | Standalone fix. Omit for detection-only packages |
| `LICENSE` | Applicable licence and notices. Retain the original terms for reused code |
| `Publish-Remediation.ps1` | Optional administrator helper, excluded from release ZIPs |

For example, the [Citrix manifest](remediations/app-removal/citrix-workspace/manifest.json) describes a removal. A detection-only package for another category might use this manifest.

```json
{
  "name": "Check the print spooler",
  "category": "Printing",
  "version": "1.0.0",
  "impact": "Reports service state",
  "context": "SYSTEM",
  "architecture": "64-bit"
}
```

Choose `SYSTEM` or `User` and `64-bit` or `32-bit`. The version identifies the script package independently of any app release. Increment it whenever a published package changes. Describe the effect on users in the impact field and keep it short enough for the catalogue.

## 2. Check the behaviour

- Use UTF-8 PowerShell files. Keep each endpoint script independent of repository files, Graph sign-in and downloaded code.
- Return detection exit code `1` only when the issue is present. Document other codes, the expected state and the behaviour of repeat runs.
- Cover a healthy device, an affected device and a failure case. State which cases were simulated and which ran on actual devices. Include a way to verify the result and recover from disruptive changes.
- Avoid personal or tenant identifiers in code, logs and Intune output. Remove secrets, publishing results and identifiable screenshots from contributions.
- Call out any app closures, file or registry deletion, dependencies and pending restarts. Review [Microsoft's script requirements](https://learn.microsoft.com/en-us/intune/device-management/tools/deploy-remediations#prerequisites).

## 3. Refresh the catalogue

Run from the repository root in PowerShell.

```powershell
./tools/Build-Library.ps1 -UpdateReadme -Build
```

Review the README changes and the ZIP in `dist/`. The builder parses PowerShell without running the endpoint scripts. It checks package structure, regenerates the catalogue and creates an archive and SHA-256 checksum per package. It does not publish to GitHub or Intune. Run it without switches for a read-only check.

Open a pull request with the package and updated catalogue. Keep build output out of source control. The Windows checks use PowerShell 5.1 and 7. A passing check confirms structure and syntax only.

## Maintainer release checklist

1. Build from the reviewed commit. Inspect the ZIP, licence and endpoint scripts. Confirm there are no publishing records or credentials.
2. Create a GitHub release for that commit with the tag `<package-id>-v<version>`. Upload the matching `.zip` and `.zip.sha256` files from `dist/`. Describe the impact and validation performed.
3. Follow the catalogue download link, compare its SHA-256 and confirm the archive contents. Publish a new version for subsequent changes so existing release links keep their original meaning.
