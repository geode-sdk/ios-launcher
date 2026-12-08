# Installing Geode on iOS

This page helps you install Geode on your iPhone or iPad. Installing Geode on iOS takes a few extra steps because of Apple's app restrictions.

> [!WARNING]
> Geode only works on **iOS 14 or later**.

> [!TIP]
> Not sure which iOS version you have? This is your **software version** (not your iPhone/iPad model, like iPhone 12). Check [Apple's guide](https://support.apple.com/en-us/109065).

## Need help?

If you're stuck, get help from the [Geode Discord server](https://discord.gg/9e43WMKzhp):

1. Join the server.
2. During onboarding, select **Get support**.
3. Create a post in **#help** with your issue and what you already tried.

If you missed onboarding, go to **Channels & Roles** and select **Get support**.

## Which method should I use?

Use the first option that fits you. **Click a guide name (blue link) to open it:**

1. **[TrollStore](./OLD-IOS-INSTALL.md) (Recommended)**
   - Best option if your device/iOS version supports it.
   - **Supported iOS:** 14.0 - 16.6.1, 16.7 RC, 17.0 (depends on device).
   - Easiest setup and most reliable.
   - **No computer required** on most supported setups.

2. **[SideStore (JIT-less)](./MODERN-IOS-INSTALL.md) (Recommended for most people)**
   - Best option if TrollStore is not available for you.
   - **Supported iOS:** iOS 14+ (iOS 16+ recommended).
   - Free, works on modern iOS versions.
   - Needs a computer for first-time setup. On iOS 27, you can use [siboot](https://github.com/FrizzleM/siboot) instead (no computer).
   - **JIT-less is recommended.**

3. **[LiveContainer + SideStore](./LIVECONTAINER-INSTALL-GUIDE.md)**
   - Use this if you already use SideStore and want to save app slots, or if SideStore alone doesn't work well for you.
   - **Supported iOS:** iOS 15+ (iOS 16+ recommended).
   - Same general compatibility as SideStore, but with extra setup.

4. **[Free (Enterprise) Certificate](./ENTERPRISE-INSTALL-GUIDE.md) (Last resort)**
   - Only use this if you cannot use TrollStore and cannot install SideStore.
   - **Supported iOS:** iOS 14+.
   - More limited, slower to use, and less reliable.

> [!NOTE]
> **JIT-less vs JIT:** JIT-less is the recommended mode. JIT needs extra setup and is less convenient, so most users should stick with JIT-less.

## Quick comparison

| Method | Supported iOS | Computer | Cost |
| --- | --- | --- | --- |
| [TrollStore](./OLD-IOS-INSTALL.md) | 14.0 - 16.6.1, 16.7 RC, 17.0 (varies) | Depends on iOS version/device | Free |
| [SideStore](./MODERN-IOS-INSTALL.md) | 14+ (16+ recommended) | Yes (first-time setup); on iOS 27, use siboot (no computer) | Free |
| [LiveContainer](./LIVECONTAINER-INSTALL-GUIDE.md) | 15+ (16+ recommended) | Yes (first-time setup); on iOS 27, use siboot (no computer) | Free |
| [Free Certificate](./ENTERPRISE-INSTALL-GUIDE.md) | 14+ | No | Free |

## Common setup notes (SideStore / LiveContainer)

These apply to the **SideStore** and **LiveContainer** guides.

### LocalDevVPN
SideStore (including the built-in SideStore inside LiveContainer) needs LocalDevVPN for some steps, like refreshing apps and enabling JIT.

- App Store link: [LocalDevVPN](https://apps.apple.com/us/app/localdevvpn/id6755608044)
- Use **Wi-Fi** (LocalDevVPN does not work on cellular).
- When a guide says to enable it, turn it on before continuing.

### Computer tools (first-time setup)
- [iLoader](https://github.com/nab138/iloader/releases) (used to install SideStore/LiveContainer and place pairing files)
- Windows only: [iTunes](https://apps.microsoft.com/detail/9pb2mz1zmb1s)
- Linux/Chromebook only: install `usbmuxd` with your distro package manager

