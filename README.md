# Talha-Streaming-Hub-PC

**Talha Streaming Hub for Windows 10 and 11 · x64**

[Download the Windows installer](https://github.com/patrickxjames/Talha-Streaming-Hub-PC/releases/download/v1.2.10/Talha_Streaming_Hub_PC_1.2.10_Setup.exe) · [Releases and SHA-256 checksum](https://github.com/patrickxjames/Talha-Streaming-Hub-PC/releases/latest)

Close any running copy before installation. Setup adds desktop and Start menu shortcuts. Remove the app from Windows Settings → Apps.

Use **/** to search and **F11** for fullscreen. The lightweight interface has no 3D effects. The player shows a Talha loading screen during language and quality changes.

During playback the catalog hides and animations pause. Close the player to return to the catalog. The app releases catalog helpers during playback and restores posters on return.

Starting with v1.2.8 the app checks GitHub Releases on startup. Use the down arrow to check again. Choose Download update, then Close and install. The app checks the release asset name, size and SHA-256 digest before opening Windows Setup. Only stable releases trigger the prompt.

Check the release notes for signing status. The installer is unsigned unless Microsoft Artifact Signing is configured. Internet access is required. Catalog and playback availability depend on the external provider. Windows installation and live playback have not been verified.

The Windows build uses the desktop app files and artwork in `windows-payload.tar.gz`, Electron and NSIS. The release workflow verifies the installed files against `payload.sha256`.

## Optional installer signing

Use a validated public trust Microsoft Artifact Signing certificate profile. Configure Azure federated identity for this repository's main branch with a certificate profile signer role scoped to that profile. Set GitHub Actions variables AZURE_CLIENT_ID, AZURE_TENANT_ID, AZURE_SUBSCRIPTION_ID, SIGN_ACCOUNT and SIGN_PROFILE. Set SIGN_ENDPOINT last to enable signing. Once enabled, the release job requires a valid timestamped Windows signature before publishing. Never commit keys or credentials.
