# SideStore: JIT setup (Optional)

Most users should use [JIT-less](./SIDESTORE-JITLESS.md) instead.

> [!NOTE]
> Make sure you already installed Geode in SideStore first: [SideStore guide](./MODERN-IOS-INSTALL.md).

## If you're on iOS 16

SideStore can enable JIT directly:

1. Turn on **LocalDevVPN**.
2. Open SideStore -> **My Apps**.
3. Hold **Geode** and tap **Enable JIT**.

## If you're on iOS 17.4+ / 26 (StikDebug)

You need a computer for the first-time pairing file setup.

1. Install **StikDebug** (IPA from [Releases](https://github.com/StephenDev0/StikDebug/releases), or add the StikDebug AltSource in SideStore).
2. Connect your device to your computer and open **iLoader**.
3. In iLoader, open **Manage Pairing File** and place it for **StikDebug**.
4. On your device, turn on **LocalDevVPN** and open **StikDebug**.
5. In Geode settings, import a certificate if needed (same certificate import flow used for JIT-less).
6. Launch Geode.

### Extra steps for iOS 26

- In StikDebug settings, enable **Silent Audio** and **Background Location**.
- If your device is reported as **Non-TXM**, enable **Always Run Scripts**.
- Allow location permission when asked.

## If you're on iOS 17.0.1 - 17.3.1

- **Recommended:** Use **JIT-less** instead ([SideStore JIT-less guide](./SIDESTORE-JITLESS.md)). No JIT setup needed.
- **If you really need JIT:** Jailbreak with [Dopamine](https://github.com/opa334/Dopamine) to get **TrollStore Lite** (works while jailbroken), then follow the [TrollStore guide](./OLD-IOS-INSTALL.md). If you don't want to jailbreak, use [SideJITServer](https://github.com/nythepegasus/SideJITServer) (requires being near your computer when enabling JIT).
