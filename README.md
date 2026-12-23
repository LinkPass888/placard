<p align="center">
  <img src="docs/images/app-icon.png" width="128" alt="Placard app icon">
</p>

# Placard

Browse, create, install, and manage PosterBoard wallpapers on iOS.

- Browse community wallpapers and import `.tendies` packages
- Create video wallpapers from clips up to 12 seconds
- Repair imported packages so the Lock Screen depth effect keeps working
- View and delete installed wallpapers
- English and Simplified Chinese

<p align="center">
  <img src="docs/images/browse-custom.png" width="360" alt="Wallpaper browser">
</p>

## Build

Requires Xcode 26+ and a physical device on iOS/iPadOS 18.0 or later. Two sandbox escapes are built in and can be switched in Settings:

- **hotd0g** (default) — iOS 15.0 – 27.3 (RC), no App Group needed. Supports optional tokens from the [blobswap](https://github.com/YangJiiii/blobswap) helper app, pasted in Settings.
- **worse_query** — iOS 26.0 or later; requires the App Group `group.$(PRODUCT_BUNDLE_IDENTIFIER)` in your provisioning profile.

Open `placard.xcodeproj`, select your signing team, and build and run on your device.

## Credits

- [Pocket Poster](https://github.com/leminlimez/Pocket-Poster) — wallpaper workflow
- [hotd0g](https://github.com/lostfnm/hotd0g) — sandbox escape
- [GestaltEdit](https://github.com/frs0n/GestaltEdit) / [worse_query](https://github.com/forcequitOS/worse_query) — file access
- [blobswap](https://github.com/YangJiiii/blobswap) — sandbox-extension tokens
- [nugget-wallpapers](https://github.com/SerStars/nugget-wallpapers) / [wallpapers](https://github.com/CAPlayground/wallpapers) — community catalog
- [NeoSpring](https://github.com/rooootdev/neospring) — SpringBoard refresh
- [ZIPFoundation](https://github.com/weichsel/ZIPFoundation) — archive handling

Wallpaper artwork belongs to its creators.

## License

[GPL-3.0](LICENSE). Incorporated code retains its upstream license.
