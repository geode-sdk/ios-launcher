# LiveContainer: JIT-less setup (Recommended)

This is the recommended mode for most users.

> [!NOTE]
> Make sure you already installed Geode in LiveContainer first: [LiveContainer guide](./LIVECONTAINER-INSTALL-GUIDE.md).

> [!WARNING]
> If Geode is set as a **shared app** in LiveContainer, convert it to a **private app**. Otherwise certificate import may fail.

## A. Set LiveContainer app options

Hold **Geode** in LiveContainer -> open its settings, then enable:

- **Fix File Picker**
- **Fix Local Notification**
- **Use LiveContainer's Bundle ID**
- **Don't Inject TweakLoader**
- **Don't Load TweakLoader**

![](./screenshots/livecontainer-jitless.png)

## B. Import/export certificate

1. In LiveContainer, go to **Settings** (bottom right).
2. Tap **Import Certificate from SideStore**.
3. Go back to **Apps** and scroll to the LiveContainer version text.
4. Tap the **version text** 5 times.
5. Tap **Export Cert**.

## C. Finish setup in Geode

1. Open **Geode**.
2. Tap **Verify Geometry Dash**.
3. Tap **Download**.
4. Open Geode **Settings**.
5. Make sure **Enable JIT-Less** is on.
6. Tap **Test JIT-Less Mode**.
7. Tap **Launch**.
