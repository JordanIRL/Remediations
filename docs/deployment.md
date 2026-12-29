# Deploy a remediation with Intune

[Back to the library](../README.md)

## 1. Review the package

Download the package ZIP from the library table and extract it. Open the scripts in a text editor. Read the package guide for scope, side effects, prerequisites and recovery. Confirm you have a way to restore anything the script removes.

Each release includes a SHA-256 checksum. Compare the digest displayed on the GitHub release with the result from `Get-FileHash -LiteralPath .\package.zip -Algorithm SHA256`, substituting your ZIP's filename. Stop if they differ.

## 2. Start with detection only

In the [Intune admin centre](https://intune.microsoft.com/), go to **Devices → Scripts and remediations → Remediations** and create a script package.

- Upload `Detect.ps1` and leave remediation empty.
- Choose the user or SYSTEM context, PowerShell architecture and signing settings specified by the package.
- Assign a small test group with representative devices. Include a device you expect to match and one you expect to stay unchanged.

In the device status report, read the detection output alongside the status. Only a detection exit code of `1` triggers remediation. Check any scan warnings, including on devices where remediation did not run.

## 3. Pilot the change

For a package with a fix, add `Remediate.ps1` from the same version as the detection script. Keep the existing pilot group, review exclusions and schedule disruptive changes outside working hours. Never upload the optional publisher as a device script.

Check the remediation output and run detection again. Verify the intended state on the device and check for side effects before expanding the assignment. For detection-only packages, leave the remediation field empty.

## 4. Stop or roll back

Remove the assignment to prevent further runs. Follow the individual package guide to restore affected software or settings. Withdrawing the assignment cannot reverse changes already made.

See [Microsoft's Remediations guidance](https://learn.microsoft.com/en-us/intune/device-management/tools/deploy-remediations) for licensing, reporting, scheduling and data handling.
