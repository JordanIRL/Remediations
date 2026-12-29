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
| **[Remove 7-Zip](remediations/app-removal/7-zip)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt archive operations | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/7-zip-v1.0.0/7-zip-v1.0.0.zip) |
| **[Remove Acrobat Reader](remediations/app-removal/acrobat-reader)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | One MSI code, may affect licensed Acrobat | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/acrobat-reader-v1.0.0/acrobat-reader-v1.0.0.zip) |
| **[Remove AnyDesk](remediations/app-removal/anydesk)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can end remote support sessions | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/anydesk-v1.0.0/anydesk-v1.0.0.zip) |
| **[Remove Citrix Workspace](remediations/app-removal/citrix-workspace)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Closes sessions and removes plug-ins | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/citrix-workspace-v1.0.0/citrix-workspace-v1.0.0.zip) |
| **[Remove Dell Command &#124; Update](remediations/app-removal/dell-command-update)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Removes the Dell update utility | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/dell-command-update-v1.0.0/dell-command-update-v1.0.0.zip) |
| **[Remove Dell Display and Peripheral Manager](remediations/app-removal/dell-display-and-peripheral-manager)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt monitor and peripheral controls | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/dell-display-and-peripheral-manager-v1.0.0/dell-display-and-peripheral-manager-v1.0.0.zip) |
| **[Remove Discord](remediations/app-removal/discord)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can disconnect voice and video calls | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/discord-v1.0.0/discord-v1.0.0.zip) |
| **[Remove GlobalProtect](remediations/app-removal/globalprotect)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can disconnect the corporate VPN | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/globalprotect-v1.0.0/globalprotect-v1.0.0.zip) |
| **[Remove Google Chrome](remediations/app-removal/google-chrome)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Closes browser windows and web apps | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/google-chrome-v1.0.0/google-chrome-v1.0.0.zip) |
| **[Remove Jabra Direct](remediations/app-removal/jabra-direct)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Removes headset management tools | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/jabra-direct-v1.0.0/jabra-direct-v1.0.0.zip) |
| **[Remove Logi Options+](remediations/app-removal/logi-options-plus)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can stop custom mouse and keyboard actions | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/logi-options-plus-v1.0.0/logi-options-plus-v1.0.0.zip) |
| **[Remove Microsoft Global Secure Access Client](remediations/app-removal/global-secure-access-client)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt access to private apps | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/global-secure-access-client-v1.0.0/global-secure-access-client-v1.0.0.zip) |
| **[Remove Microsoft OneDrive](remediations/app-removal/onedrive)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Stops file synchronisation | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/onedrive-v1.0.0/onedrive-v1.0.0.zip) |
| **[Remove Microsoft Teams](remediations/app-removal/microsoft-teams)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Removes Teams for existing and new users | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/microsoft-teams-v1.0.0/microsoft-teams-v1.0.0.zip) |
| **[Remove Mozilla Firefox](remediations/app-removal/firefox)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Closes open browser windows | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/firefox-v1.0.0/firefox-v1.0.0.zip) |
| **[Remove NordPass](remediations/app-removal/nordpass)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Closes the password manager | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/nordpass-v1.0.0/nordpass-v1.0.0.zip) |
| **[Remove Notepad++](remediations/app-removal/notepad-plus-plus)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Closes editors with unsaved tabs | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/notepad-plus-plus-v1.0.0/notepad-plus-plus-v1.0.0.zip) |
| **[Remove Obsidian](remediations/app-removal/obsidian)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt editing and sync | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/obsidian-v1.0.0/obsidian-v1.0.0.zip) |
| **[Remove PDFgear](remediations/app-removal/pdfgear)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt PDF editing | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/pdfgear-v1.0.0/pdfgear-v1.0.0.zip) |
| **[Remove PowerToys (Preview)](remediations/app-removal/powertoys-preview)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can stop shortcuts and key remaps | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/powertoys-preview-v1.0.0/powertoys-preview-v1.0.0.zip) |
| **[Remove Slack](remediations/app-removal/slack)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt calls and file transfers | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/slack-v1.0.0/slack-v1.0.0.zip) |
| **[Remove Spotify](remediations/app-removal/spotify)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Stops playback in the desktop app | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/spotify-v1.0.0/spotify-v1.0.0.zip) |
| **[Remove TeamViewer](remediations/app-removal/teamviewer)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can disconnect remote support sessions | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/teamviewer-v1.0.0/teamviewer-v1.0.0.zip) |
| **[Remove TeamViewer QS](remediations/app-removal/teamviewer-qs)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can end active TeamViewer sessions | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/teamviewer-qs-v1.0.0/teamviewer-qs-v1.0.0.zip) |
| **[Remove Visual Studio Code](remediations/app-removal/visual-studio-code)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Closes editors and integrated terminals | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/visual-studio-code-v1.0.0/visual-studio-code-v1.0.0.zip) |
| **[Remove VLC media player](remediations/app-removal/vlc-media-player)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt playback or recording | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/vlc-media-player-v1.0.0/vlc-media-player-v1.0.0.zip) |
| **[Remove WinRAR](remediations/app-removal/winrar)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt archive operations | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/winrar-v1.0.0/winrar-v1.0.0.zip) |
| **[Remove Zoom Workplace](remediations/app-removal/zoom-workplace)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt meetings and sharing | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/zoom-workplace-v1.0.0/zoom-workplace-v1.0.0.zip) |

<!-- catalog:end -->

Each ZIP includes the endpoint scripts, guide and licence. Publishing tools are separate. [All releases ↗](https://github.com/JordanIRL/Remediations/releases)

## Start with detection

1. **Review the scope.** Check the target apps, affected users and known limitations in the package guide.
2. **Pilot `Detect.ps1` on its own.** Compare the results with the devices you expected to match.
3. **Add `Remediate.ps1` when ready.** Confirm the result in your pilot group before wider deployment.

[Configure Intune and interpret results →](docs/deployment.md)

---

Found an issue? [Report it here](https://github.com/JordanIRL/Remediations/issues/new?template=report.yml). Remove user, device and tenant details from examples before posting.
