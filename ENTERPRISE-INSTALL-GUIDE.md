# Install Geode with a Free (Enterprise) Certificate (Last Resort)

> [!WARNING]
> This is the least convenient option. Only use it if you **can't use TrollStore** and **can't install SideStore**.

| | |
| --- | --- |
| **Supported iOS** | iOS 14+ |
| **Computer required?** | No |
| **Cost** | Free |

## Before you use this method

- This method is slower and more tedious than other options.
- You will need to re-patch/reinstall the Geode Helper when you install/update/enable/disable mods, update Geode, or launch in safe mode.
- Free/enterprise certificates may be unreliable and can be revoked.

> [!WARNING]
> This guide does not explain how to obtain these certificates. "Free" enterprise certificates violate [Apple's Terms of Service](https://developer.apple.com/support/terms/apple-developer-program-license-agreement/#ADPLA5) and may get your device blacklisted. This guide is for educational purposes only. Use at your own risk.

## Prerequisites

- Geometry Dash installed (full version)
- Internet connection
- A signing/installer app with a certificate (e.g. KSign, Feather)
- Geode launcher IPA from [Releases](https://github.com/geode-sdk/ios-launcher/releases/latest)
- At least ~400 MB free storage

## Setup

1. Install and open the Geode launcher.
2. Verify Geometry Dash ownership and download required files.
3. In Geode settings, enable **Enterprise Mode**.
4. Exit settings. A small status dot appears in the top-right (patch status).
5. Tap **Launch** and follow the on-screen instructions.
6. When patching finishes, install the generated **`Helper.ipa`** using your signer/installer.
7. Open the Helper through the Geode launcher (not directly).

## Patch status dot

- 🟢 **Green** - No patch needed
- 🟡 **Yellow** - Patch needed (mods/settings changed)
- 🟠 **Orange** - Patch/compression in progress or interrupted
- 🔴 **Red** - Patch required (e.g. Geode update / forced)

## Important notes

> [!CAUTION]
> Do **not** uninstall the Helper to "fix" things unless you know what you're doing. Uninstalling it will delete your save data, mods, and mod settings in the Helper.

- Always launch the Helper from the Geode launcher.

## Done

After launching through Geode, press the **Geode** button in-game to manage mods.
