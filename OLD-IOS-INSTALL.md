# Install Geode with TrollStore

TrollStore is the best option when your device supports it.

| | |
| --- | --- |
| **Supported iOS** | iOS 14.0 - 16.6.1, 16.7 RC, 17.0 (TrollStore support varies by device/iOS) |
| **Computer required?** | Depends on iOS version/device |
| **Cost** | Free |

> [!TIP]
> If you can install TrollStore, use this method over SideStore/JIT-less.

## Before you start

- A device/iOS version that supports TrollStore
- TrollStore installed first (follow the [TrollStore install guide](https://ios.cfw.guide/installing-trollstore/))
- Geometry Dash installed (full version)
- Geode launcher IPA from [Releases](https://github.com/geode-sdk/ios-launcher/releases/latest)

## Install

1. Download the Geode launcher **`.ipa`** from [Releases](https://github.com/geode-sdk/ios-launcher/releases/latest).
2. Open the IPA in **TrollStore** to install it.
3. Open **Geode**.
4. If needed, go to Geode **Settings** and make sure the JIT enabler is set to **TrollStore**.
5. Tap **Launch**.

If Geode does not launch with JIT through TrollStore, check these TrollStore settings:

- Open **TrollStore** -> **Settings**
- Enable **URL Scheme Enabled**
- Tap **Rebuild Icon Cache**

## Jailbreak users (small note)

If TrollStore is not supported on your iOS version, you may use **TrollStore Lite** instead (requires a jailbreak).

If you are already jailbroken and prefer a tweak-based setup, you can use the **`.tipa`** from Releases and install **Geode Inject** from `https://ios-repo.geode-sdk.org`.

This is optional. For most users, the normal TrollStore app install is the simpler choice.

> [!WARNING]
> If you use the jailbreak tweak, Geode will stop working after the jailbreak is lost (reboot/battery drain on non-persistent setups) until you re-jailbreak.

## Next step

Open Geometry Dash through Geode and press the **Geode** button to install mods.
