# Geode iOS Launcher
Manages installing and launching **Geometry Dash** with **Geode** for iOS.

<p align="center">
	<img src="/screenshots/thumbnail.png" />
</p>

<h3 align="center">
<a href="https://altdirect.app/?url=https://ios-repo.geode-sdk.org/altsource/main.json&exclude=trollapps"><img src="https://altdirect.app/assets/png/AltSource_Blue.png" target="_blank" width="200"></a>
&nbsp;
<a href="https://github.com/geode-sdk/ios-launcher/releases/latest"><img src="https://altdirect.app/assets/png/Download_Blue.png" target="_blank" width="200"></a>
</h3>

## Requirements
- iOS/iPadOS 14.0 or later
- Full version of Geometry Dash installed
- An internet connection

## Quick Start
1. Navigate to https://github.com/geode-sdk/ios-launcher/releases/latest, if you are not **jailbroken**, download the latest **ipa** file. If you wish to use the tweak and have **TrollStore**, download the latest **tipa** file.
2. Install the launcher by following the [Installation Guide](./INSTALL.md). You can also access this guide by going in to the **INSTALL.md** file in this repository.
3. Enjoy using Geode!

## Support

If you have any further questions, or need help, be sure to join [our Discord server](https://discord.gg/9e43WMKzhp)!

## Building / Development

To build this project, you must have the following prerequisites installed:
- [Theos](https://theos.dev/docs/) [WSL for Windows and GNU/Linux]
- [make](https://formulae.brew.sh/formula/make) [Mac OS only]

After installing these, you can compile the project by running:
```bash
git clone --recurse-submodules https://github.com/geode-sdk/ios-launcher
cd ios-launcher
make package FINALPACKAGE=1 STRIP=0
```

## Libraries
- [LiveContainer](https://github.com/khanhduytran0/LiveContainer) - Made the launcher possible!
- Feather's [Zsign](https://github.com/khcrysalis/Zsign-Package) fork - For signing the app and mods for allowing the launcher to load JIT-less! (Originally made by [zhlynn](https://github.com/zhlynn/zsign), but forked for [Feather](https://github.com/khcrysalis/Feather))
- [MSColorPicker](https://github.com/sgl0v/MSColorPicker) - Helper for Color Picking
- [GCDWebServer](https://github.com/swisspol/GCDWebServer) - For the web debug panel!

## License
This project is licensed under the [Boost Software License 1.0](./LICENSE). Additionally, this project also uses code from [LiveContainer](https://github.com/khanhduytran0/LiveContainer). View the [NOTICE.md](./NOTICE.md) for more details.
