# LiveContainer: JIT setup (Optional)

Most users should use [JIT-less](./LIVECONTAINER-JITLESS.md) instead.

> [!NOTE]
> Make sure you already installed Geode in LiveContainer first: [LiveContainer guide](./LIVECONTAINER-INSTALL-GUIDE.md).

## iOS 16 or below

You can use SideStore's built-in JIT (hold Geode in SideStore -> **Enable JIT**) after installing/configuring it.

## iOS 17.4+ / 26 (StikDebug)

1. Install **StikDebug** via SideStore (not inside LiveContainer).
2. In iLoader on your computer, place the pairing file for **StikDebug** (**Manage Pairing File**).
3. In LiveContainer, open Geode app settings and enable:
   - **Launch with JIT**
   - **Use LiveContainer's Bundle ID**
   - **Don't Inject TweakLoader**
   - **Don't Load TweakLoader**
4. In LiveContainer settings, set the JIT enabler to **StikDebug** (not "StikDebug (Another LiveContainer)").
5. Turn on **LocalDevVPN** and launch Geode.

![](./screenshots/livecontainer.png)

### Extra steps for iOS 26

- Enable **Use LiveContainer's Bundle ID** (required on iOS 26).
- Download [TuliphookJIT.js](https://github.com/geode-sdk/ios-launcher/blob/main/TuliphookJIT.js) and select it as the **JIT Launch Script** for Geode in LiveContainer.
- In StikDebug settings, enable **Silent Audio** and **Background Location**.
- If your device is reported as **Non-TXM**, enable **Always Run Scripts**.
- Import a certificate in StikDebug settings (same certificate steps as JIT-less: [LiveContainer JIT-less guide](./LIVECONTAINER-JITLESS.md#b-importexport-certificate)).

## iOS 17.0.1 - 17.3.1

- **Recommended:** Use **JIT-less** instead ([LiveContainer JIT-less guide](./LIVECONTAINER-JITLESS.md)). No JIT setup needed.
- **If you really need JIT:** Jailbreak with [Dopamine](https://github.com/opa334/Dopamine) to get **TrollStore Lite** (works while jailbroken), then follow the [TrollStore guide](./OLD-IOS-INSTALL.md). If you don't want to jailbreak, use [SideJITServer](https://github.com/nythepegasus/SideJITServer) and set the JIT enabler to **SideJITServer** (requires being near your computer when enabling JIT). StikDebug does not support this iOS range.
