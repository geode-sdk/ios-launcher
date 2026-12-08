# Install Geode with SideStore

This is the recommended option for most people who can't use TrollStore.

| | |
| --- | --- |
| **Supported iOS** | iOS 14+ (SideStore compatibility may vary by iOS version) |
| **Computer required?** | Yes (first-time setup); on iOS 27, use siboot (no computer) |
| **Cost** | Free |

> [!NOTE]
> **JIT-less is recommended.** Only use JIT if you know you need it.

## Prerequisites

### Option A: No computer (iOS 27, siboot)
- iPhone/iPad on **iOS 27**
- Wi-Fi connection (LocalDevVPN does not work on cellular)
- [a-Shell mini](https://apps.apple.com/app/id1543537943)
- [LocalDevVPN](https://apps.apple.com/us/app/localdevvpn/id6755608044)
- An Apple ID
- Geometry Dash installed (full version)
- A device passcode (needed for pairing)

### Option B: Computer
**On your computer**
- Windows, macOS, or Linux
- [iLoader](https://github.com/nab138/iloader/releases)
- **Windows only:** [iTunes](https://apps.microsoft.com/detail/9pb2mz1zmb1s)
- **Linux/Chromebook only:** `usbmuxd` (install via your distro's package manager)

**On your iOS device**
- Wi-Fi connection (LocalDevVPN does not work on cellular)
- [LocalDevVPN](https://apps.apple.com/us/app/localdevvpn/id6755608044)
- An Apple ID (a secondary Apple ID is recommended)
- A USB cable
- A device passcode (needed for pairing/setup)
- Geometry Dash installed (full version)
- Geode launcher IPA from [Releases](https://github.com/geode-sdk/ios-launcher/releases/latest)

## No-computer option (iOS 27 via siboot)

If you're on **iOS 27 or later**, you can install SideStore without a computer using [siboot](https://github.com/FrizzleM/siboot) (runs in a-Shell mini).

> [!CAUTION]
> Only use the official siboot source: https://github.com/FrizzleM/siboot  
> Do not paste any siboot commands from any other source. It will ask for your Apple Account.

1. Install [a-Shell mini](https://apps.apple.com/app/id1543537943) and [LocalDevVPN](https://apps.apple.com/us/app/localdevvpn/id6755608044).
2. Enable **Developer Mode** (see [Part 2](#part-2-enable-developer-mode-required-for-sideloaded-apps)).
3. Connect to Wi-Fi, then connect **LocalDevVPN**.
4. Open a-Shell mini and run the official install command:

   ```sh
   curl -fsSL https://raw.githubusercontent.com/FrizzleM/siboot/main/ashell/install.sh | sh
   ```

5. Follow siboot's on-screen setup (pairing/sign-in). When asked, allow local network access.
6. In siboot, install **SideStore** (or **LiveContainer + SideStore** if you plan to use LiveContainer).
7. After SideStore is installed, continue with [**Part 3: Install Geode in SideStore**](#part-3-install-geode-in-sidestore) below.

> [!NOTE]
> If you see **Untrusted Developer** when opening SideStore, go to:
> `Settings -> General -> VPN & Device Management -> <your Apple ID>` and tap **Trust**.

## Part 1: Install SideStore (computer method)

1. Connect your iPhone/iPad to your computer with a USB cable.
2. If prompted, tap **Trust** on your device (this matters).
3. Install and open **iLoader** on your computer.
4. Sign in with your Apple ID in iLoader.
5. In iLoader, go to **Installers** and select **SideStore (Stable)**.
6. After it installs, follow **Part 2** before opening SideStore.

> [!NOTE]
> If you see **Untrusted Developer** when opening SideStore, go to:
> `Settings -> General -> VPN & Device Management -> <your Apple ID>` and tap **Trust**.

## Part 2: Enable Developer Mode (required for sideloaded apps)

You need to enable Developer Mode before you can open SideStore.

1. On your device, go to `Settings -> Privacy & Security -> Developer Mode`.
2. Turn it on.
3. Restart if iOS asks you to.
4. After restart, confirm **Turn On**.

If you don't see Developer Mode yet, make sure SideStore is installed first, then check again.

![](https://faq.altstore.io/~gitbook/image?url=https%3A%2F%2F2606795771-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FAfe8qEztjcTjsjjaMBY2%252Fuploads%252FWSvXhUTj8UZyGd1ex652%252FFcejvMRXgAE8k3R.jpg%3Falt%3Dmedia%26token%3D5e380cd0-be4e-406a-914b-8fa0519e1196&width=768&dpr=2&quality=100&sign=8860eb96&sv=2)

## Part 3: Install Geode in SideStore

1. Turn on **LocalDevVPN** on your device.
2. Open **SideStore**.
3. Go to **My Apps** and tap **+**.
4. Select the Geode launcher `.ipa` you downloaded.
5. Wait for SideStore to install it.

### Optional: Add the Geode source (AltSource)

If you want SideStore to show Geode in the Browse tab:

1. In SideStore, go to **Sources** -> **+**.
2. Add the Geode source (recommended sources may show it as **Geode**).
3. Go to **Browse** -> **Games** -> **Geode** -> **Free**.

> [!NOTE]
> The AltSource version may receive updates later than the GitHub release.

## Part 4: Set up Geode

**Use JIT-less (recommended).** Most users should not use JIT.

- [**JIT-less (Recommended)**](./SIDESTORE-JITLESS.md) — use this unless you have a specific reason to use JIT
- [JIT (Optional, advanced)](./SIDESTORE-JIT.md) — only if you really need it

## Refreshing (important)

SideStore apps expire after 7 days unless refreshed.

- Connect to **LocalDevVPN**
- Open **SideStore**
- Go to **My Apps**
- Tap **Refresh All**

## Done

You should now be able to open Geometry Dash with Geode. Press the **Geode** button in-game to browse and install mods.
