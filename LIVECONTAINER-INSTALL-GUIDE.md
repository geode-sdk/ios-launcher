# Install Geode with LiveContainer (+ SideStore)

Use this method if you already use SideStore and want to save app slots.

| | |
| --- | --- |
| **Supported iOS** | iOS 15+ (iOS 16+ recommended) |
| **Computer required?** | Yes (first-time setup); on iOS 27, use siboot (no computer) |
| **Cost** | Free |

> [!NOTE]
> **JIT-less is recommended.**

## Prerequisites

### Option A: No computer (iOS 27, siboot)
- iPhone/iPad on **iOS 27**
- Wi-Fi connection (LocalDevVPN does not work on cellular)
- [a-Shell mini](https://apps.apple.com/app/id1543537943)
- [LocalDevVPN](https://apps.apple.com/us/app/localdevvpn/id6755608044)
- An Apple ID
- Geometry Dash installed (full version)
- A device passcode (needed for pairing)

> [!TIP]
> Use the [SideStore guide's siboot section](./MODERN-IOS-INSTALL.md#no-computer-option-ios-27-via-siboot) to install **LiveContainer + SideStore** with siboot, then come back here at [Part 3](#part-3-set-up-livecontainer).

### Option B: Computer
**On your computer**
- Windows, macOS, or Linux
- [iLoader](https://github.com/nab138/iloader/releases)
- **Windows only:** [iTunes](https://apps.microsoft.com/detail/9pb2mz1zmb1s)
- **Linux/Chromebook only:** `usbmuxd` (install via your distro's package manager)

**On your iOS device**
- Wi-Fi connection (LocalDevVPN does not work on cellular)
- [LocalDevVPN](https://apps.apple.com/us/app/localdevvpn/id6755608044)
- An Apple ID
- A USB cable
- A device passcode (needed for pairing)
- Geometry Dash installed (full version)
- Geode launcher IPA from [Releases](https://github.com/geode-sdk/ios-launcher/releases/latest)

## Part 1: Install LiveContainer + SideStore

1. Connect your device to your computer and tap **Trust** if prompted.
2. Open **iLoader** and sign in with your Apple ID.
3. In **Installers**, choose:
   - **LiveContainer+SideStore (Stable)** for normal setups
   - **LiveContainer+SideStore (Nightly)** if you are on a very new iOS version (e.g. iOS 26.4+)
4. Install it.
5. If you see **Untrusted Developer**, go to `Settings -> General -> VPN & Device Management` and trust your Apple ID.

## Part 2: Enable Developer Mode

You need to enable Developer Mode before you can open SideStore or LiveContainer.

1. Go to `Settings -> Privacy & Security -> Developer Mode`.
2. Turn it on.
3. Restart if iOS asks you to.
4. After restart, confirm **Turn On**.

If you don't see Developer Mode yet, make sure SideStore/LiveContainer is installed first, then check again.

![](https://faq.altstore.io/~gitbook/image?url=https%3A%2F%2F2606795771-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FAfe8qEztjcTjsjjaMBY2%252Fuploads%252FWSvXhUTj8UZyGd1ex652%252FFcejvMRXgAE8k3R.jpg%3Falt%3Dmedia%26token%3D5e380cd0-be4e-406a-914b-8fa0519e1196&width=768&dpr=2&quality=100&sign=8860eb96&sv=2)

## Part 3: Set up LiveContainer

Follow the on-screen LiveContainer setup and connect it to SideStore.

![](https://livecontainer.github.io/img/lc_sidestore/4.jpg)
![](https://livecontainer.github.io/img/lc_sidestore/5.jpg)
![](https://livecontainer.github.io/img/lc_sidestore/6.jpg)
![](https://livecontainer.github.io/img/lc_sidestore/7.jpg)

## Part 4: Install Geode in LiveContainer

1. Turn on **LocalDevVPN**.
2. Open **LiveContainer**.
3. Install Geode either by:
   - adding the Geode source `https://ios-repo.geode-sdk.org/altsource/main.json` in **Sources**, then installing it, or
   - installing the Geode `.ipa` directly.

## Part 5: Set up Geode

**Use JIT-less (recommended).** Most users should not use JIT.

- **[JIT-less (Recommended)](./LIVECONTAINER-JITLESS.md)** — use this unless you have a specific reason to use JIT
- [JIT (Optional, advanced)](./LIVECONTAINER-JIT.md) — only if you really need it

## Refreshing

SideStore/LiveContainer apps expire after 7 days unless refreshed.

1. Turn on **LocalDevVPN**
2. Open SideStore (in LiveContainer)
3. Tap **Refresh All**

## Done

Open Geode and launch Geometry Dash. Press the **Geode** button in-game to install mods.
