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
| **[7-Zip](remediations/app-removal/7-zip)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt archive operations | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/7-zip-v2.0.0/7-zip-v2.0.0.zip) |
| **[Acrobat Reader](remediations/app-removal/acrobat-reader)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can affect licensed Acrobat | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/acrobat-reader-v2.0.0/acrobat-reader-v2.0.0.zip) |
| **[AnyDesk](remediations/app-removal/anydesk)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can end remote support sessions | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/anydesk-v2.0.0/anydesk-v2.0.0.zip) |
| **[Audacity](remediations/app-removal/audacity)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt audio recording and editing | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/audacity-v1.0.0/audacity-v1.0.0.zip) |
| **[Bitwarden Password Manager](remediations/app-removal/bitwarden-password-manager)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Closes the vault and removes Store copies | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/bitwarden-password-manager-v1.0.0/bitwarden-password-manager-v1.0.0.zip) |
| **[Citrix Workspace](remediations/app-removal/citrix-workspace)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can disconnect active Citrix sessions | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/citrix-workspace-v2.0.0/citrix-workspace-v2.0.0.zip) |
| **[Dell Command &#124; Update](remediations/app-removal/dell-command-update)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Removes the Dell update utility | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/dell-command-update-v2.0.0/dell-command-update-v2.0.0.zip) |
| **[Dell Display and Peripheral Manager](remediations/app-removal/dell-display-and-peripheral-manager)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Also removes Dell Display Manager | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/dell-display-and-peripheral-manager-v2.0.0/dell-display-and-peripheral-manager-v2.0.0.zip) |
| **[Discord](remediations/app-removal/discord)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can disconnect voice and video calls | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/discord-v2.0.0/discord-v2.0.0.zip) |
| **[Dropbox](remediations/app-removal/dropbox)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt file synchronisation | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/dropbox-v1.0.0/dropbox-v1.0.0.zip) |
| **[Everything](remediations/app-removal/everything)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Removes the file search utility | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/everything-v1.0.0/everything-v1.0.0.zip) |
| **[Git](remediations/app-removal/git)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt source control and builds | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/git-v1.0.0/git-v1.0.0.zip) |
| **[GitHub Desktop](remediations/app-removal/github-desktop)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt repository operations | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/github-desktop-v1.0.0/github-desktop-v1.0.0.zip) |
| **[GlobalProtect](remediations/app-removal/globalprotect)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can disconnect the corporate VPN | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/globalprotect-v2.0.0/globalprotect-v2.0.0.zip) |
| **[Google Chrome](remediations/app-removal/google-chrome)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Closes browser windows and web apps | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/google-chrome-v2.0.0/google-chrome-v2.0.0.zip) |
| **[HandBrake](remediations/app-removal/handbrake)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can stop video encoding | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/handbrake-v1.0.0/handbrake-v1.0.0.zip) |
| **[Jabra Direct](remediations/app-removal/jabra-direct)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Removes headset management tools | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/jabra-direct-v2.0.0/jabra-direct-v2.0.0.zip) |
| **[KeePassXC](remediations/app-removal/keepassxc)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can close open password databases | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/keepassxc-v1.0.0/keepassxc-v1.0.0.zip) |
| **[LibreOffice](remediations/app-removal/libreoffice)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can close documents and spreadsheets | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/libreoffice-v1.0.0/libreoffice-v1.0.0.zip) |
| **[Logi Options+](remediations/app-removal/logi-options-plus)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can stop custom mouse and keyboard actions | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/logi-options-plus-v2.0.0/logi-options-plus-v2.0.0.zip) |
| **[Microsoft Global Secure Access Client](remediations/app-removal/global-secure-access-client)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt access to private apps | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/global-secure-access-client-v2.0.0/global-secure-access-client-v2.0.0.zip) |
| **[Microsoft OneDrive](remediations/app-removal/onedrive)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Stops file synchronisation | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/onedrive-v2.0.0/onedrive-v2.0.0.zip) |
| **[Microsoft Teams](remediations/app-removal/microsoft-teams)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Removes Teams for existing and new users | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/microsoft-teams-v2.0.0/microsoft-teams-v2.0.0.zip) |
| **[Mozilla Firefox](remediations/app-removal/firefox)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Closes open browser windows | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/firefox-v2.0.0/firefox-v2.0.0.zip) |
| **[Mozilla Thunderbird](remediations/app-removal/thunderbird)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt mail and calendar access | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/thunderbird-v1.0.0/thunderbird-v1.0.0.zip) |
| **[Node.js](remediations/app-removal/node-js)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can break builds and local services | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/node-js-v1.0.0/node-js-v1.0.0.zip) |
| **[NordPass](remediations/app-removal/nordpass)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Closes the password manager | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/nordpass-v2.0.0/nordpass-v2.0.0.zip) |
| **[Notepad++](remediations/app-removal/notepad-plus-plus)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Closes editors with unsaved tabs | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/notepad-plus-plus-v2.0.0/notepad-plus-plus-v2.0.0.zip) |
| **[OBS Studio](remediations/app-removal/obs-studio)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can stop live streams and recordings | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/obs-studio-v1.0.0/obs-studio-v1.0.0.zip) |
| **[Obsidian](remediations/app-removal/obsidian)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt editing and sync | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/obsidian-v2.0.0/obsidian-v2.0.0.zip) |
| **[OpenVPN](remediations/app-removal/openvpn)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can disconnect VPN sessions | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/openvpn-v1.0.0/openvpn-v1.0.0.zip) |
| **[PDFgear](remediations/app-removal/pdfgear)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt PDF editing | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/pdfgear-v2.0.0/pdfgear-v2.0.0.zip) |
| **[PowerShell (desktop)](remediations/app-removal/powershell-7)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can break scripts that depend on pwsh | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/powershell-7-v1.0.0/powershell-7-v1.0.0.zip) |
| **[PowerShell (MSIX)](remediations/app-removal/powershell-msix)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Removes Store copies and provisioning | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/powershell-msix-v1.0.0/powershell-msix-v1.0.0.zip) |
| **[PowerToys (Preview)](remediations/app-removal/powertoys-preview)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can stop shortcuts and key remaps | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/powertoys-preview-v2.0.0/powertoys-preview-v2.0.0.zip) |
| **[PuTTY](remediations/app-removal/putty)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt terminal and SSH sessions | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/putty-v1.0.0/putty-v1.0.0.zip) |
| **[Python (desktop)](remediations/app-removal/python-3-13)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can remove multiple Python versions | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/python-3-13-v1.0.0/python-3-13-v1.0.0.zip) |
| **[ShareX](remediations/app-removal/sharex)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt captures and uploads | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/sharex-v1.0.0/sharex-v1.0.0.zip) |
| **[Slack](remediations/app-removal/slack)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt calls and file transfers | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/slack-v2.0.0/slack-v2.0.0.zip) |
| **[SoapUI](remediations/app-removal/soapui)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt API tests | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/soapui-v1.0.0/soapui-v1.0.0.zip) |
| **[Spotify](remediations/app-removal/spotify)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Stops playback in the desktop app | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/spotify-v2.0.0/spotify-v2.0.0.zip) |
| **[SumatraPDF](remediations/app-removal/sumatrapdf)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can close open documents | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/sumatrapdf-v1.0.0/sumatrapdf-v1.0.0.zip) |
| **[TeamViewer](remediations/app-removal/teamviewer)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Includes TeamViewer Remote | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/teamviewer-v2.0.0/teamviewer-v2.0.0.zip) |
| **[TeamViewer QS](remediations/app-removal/teamviewer-qs)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Also removes full TeamViewer and Remote | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/teamviewer-qs-v2.0.0/teamviewer-qs-v2.0.0.zip) |
| **[TreeSize Free](remediations/app-removal/treesize-free)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt disk usage scans | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/treesize-free-v1.0.0/treesize-free-v1.0.0.zip) |
| **[Visual Studio Code](remediations/app-removal/visual-studio-code)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Closes editors and integrated terminals | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/visual-studio-code-v2.0.0/visual-studio-code-v2.0.0.zip) |
| **[VLC media player](remediations/app-removal/vlc-media-player)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt playback or recording | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/vlc-media-player-v2.0.0/vlc-media-player-v2.0.0.zip) |
| **[Windows Terminal](remediations/app-removal/windows-terminal)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can close terminals and remove provisioning | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/windows-terminal-v1.0.0/windows-terminal-v1.0.0.zip) |
| **[WinMerge](remediations/app-removal/winmerge)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt file comparisons and merges | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/winmerge-v1.0.0/winmerge-v1.0.0.zip) |
| **[WinRAR](remediations/app-removal/winrar)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt archive operations | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/winrar-v2.0.0/winrar-v2.0.0.zip) |
| **[Wireshark](remediations/app-removal/wireshark)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt packet capture | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/wireshark-v1.0.0/wireshark-v1.0.0.zip) |
| **[XAMPP](remediations/app-removal/xampp)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt local sites and databases | [ZIP v1.0.0](https://github.com/JordanIRL/Remediations/releases/download/xampp-v1.0.0/xampp-v1.0.0.zip) |
| **[Zoom Workplace](remediations/app-removal/zoom-workplace)**<br><sub>App removal &middot; SYSTEM &middot; 64-bit</sub> | Can interrupt meetings and sharing | [ZIP v2.0.0](https://github.com/JordanIRL/Remediations/releases/download/zoom-workplace-v2.0.0/zoom-workplace-v2.0.0.zip) |

<!-- catalog:end -->

Each ZIP includes the endpoint scripts, guide and licence. Publishing tools are separate. [All releases ↗](https://github.com/JordanIRL/Remediations/releases)

## Start with detection

1. **Review the scope.** Check the target apps, affected users and known limitations in the package guide.
2. **Pilot `Detect.ps1` on its own.** Compare the results with the devices you expected to match.
3. **Add `Remediate.ps1` when ready.** Confirm the result in your pilot group before wider deployment.

[Configure Intune and interpret results →](docs/deployment.md)

---

Found an issue? [Report it here](https://github.com/JordanIRL/Remediations/issues/new?template=report.yml). Remove user, device and tenant details from examples before posting.
