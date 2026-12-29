# iOS development build evidence

**Status:** current development iOS archive built from the 29 December 2026 tree; signed for local development only, **not for distribution and not installed or launched on any device**. It uses the Release configuration but is signed with an Apple Development certificate for a Personal Team. Do not use this build for TestFlight or store submission.

**Built:** 2026-12-29 on macOS arm64, Xcode 27.0 (27A266a), Godot 4.7.2.stable.official.ed1daf0bf.

## Current artifact (r20)

| Field | Value |
|---|---|
| Bundle identifier | `id.co.shr.artsimulator` |
| Version | `1.6.0` / build `16` |
| Configuration | Release, arm64 |
| Runtime pack SHA-256 | `9eb9218be8c2ec1ebfbcecf1ff59d968f723e01096d61002166907446cdbac25` |
| Runtime pack size | 76,866,756 bytes |
| App binary size | 63,341,344 bytes |
| App bundle size | 135 MiB |
| Signing | `Apple Development: abiieez@gmail.com (JUXR27P7D4)`, team `TKRZU4477P` (Personal Team) |
| Archive path (local, untracked) | `/tmp/art-quality-audit/godot/r48-ios/ART-Simulator-r20.xcarchive` |
| Reproducible build script | `scripts/export_ios.sh` |

### Verified

- `scripts/export_ios.sh` ran Godot import and the Godot TDD suite from the current tree: **2,817 passed, 0 failed**.
- The script exported the current PCK and generated the Xcode project, applied the documented template shim, and archived the app for generic iOS with automatic Personal Team provisioning.
- `codesign --verify --deep --strict` passed for the archived app; the identity is an Apple Development certificate, not a distribution certificate.
- The archive's `ART-Simulator.pck` is byte-for-byte identical to the freshly exported PCK, with SHA-256 `015eff26011d40b60f06cff8286f21f967bb9092dee67b4b8ca1d76487822a12`.
- The archive's `Info.plist` reports version 1.6.0 / build 16, bundle `id.co.shr.artsimulator`, arm64, team `TKRZU4477P`.
- `godot/export_presets.cfg` is restored byte-for-byte to its pre-build state; `application/app_store_team_id` remains empty in source.

### What the current pack contains

The r20 pack is built from the current project and adds the packaged **Fraunces OFL and DejaVu licence notices** to the build; it includes **Text & UI Size** (100% / 115% / 130%, persisted `ui_scale`, applied at boot and after reset); **Surat dari Kampung** (the 22nd phone app, twelve bilingual family letters, 24 reply choices and the unread-letter badge); the eighth walkable area, **Kantor Agensi ART**, with its Papan Karier board, daily consultation and rotating bilingual tips; the eight-destination map with a responsive grid; Pasar Pagi, Balai Warga, Taman Bibit and the original customer-side Warung Bu Tini; seasonal Ramadhan/Lebaran events and hall dressing; the drawn side-activity boards; the 30-stamp Papan Rezeki board; ambient neighborhood small talk and reactions; the adaptive layered audio mix; the shared UI token ramp; live ID/EN re-localization; and the 30 px touch-scroll deadzone/drag pass-through fix. Those are source/pack contents, **not runtime observations on an iPhone**.

The r20 pack is 2,265,524 bytes larger than the installed r15 pack (74,601,232 bytes, SHA-256 `0ac22624afb70aa804a3cb5fa96978ccc0a7e33c3c4f3e534af1f5e701398da6`). The *r15* pack is the one still installed on the physical device and is stale; it predates the 28–29 December additions, including the career office.

## Device and simulator status

- **Physical iPhone:** The earlier r15 archive was installed and launched on the physical iPhone 12 named "iPhone 25" (iOS 27.2.1) on 28 December. At the time of the r20 build, `xcrun devicectl` still did not list that device as available, so **r20 was not installed or launched**. The installed app remains the stale r15 pack. No on-device frame pacing, thermal, battery, audio or touch validation applies to r20.
- **iOS 27 simulator:** No runtime smoke was possible with the Godot 4.7.2 iOS template. Its `ios-arm64_x86_64-simulator` slice advertises arm64 in `Info.plist`, but `libgodot.a` in that slice is physically **x86_64-only**. Linking for the arm64 iPhone 18 Pro simulator fails; an x86_64 simulator build succeeds, but `simctl install` rejects it on the Apple Silicon host ("Needs to be Updated"). Do not repeat these attempts unless the engine/template changes.

## Local workarounds, not store readiness

- `scripts/export_ios.sh` supplies the Apple team ID to the generated Xcode project and restores `godot/export_presets.cfg` afterwards. Set `IOS_TEAM_ID` to the maintainer's team.
- Godot 4.7.2's iOS template references `SDL_IsIPad`/`SDL_IsAppleTV` without defining them. The script adds the documented upstream fix from Godot PR #123903 (issue #122549) to the generated `dummy.cpp`. This is a local template workaround, not a project feature.
- Set `GODOT_HOME` to a home directory containing the Godot 4.7.2 iOS export template when the default HOME does not have it. Godot runs with that HOME; `xcodebuild` keeps the real HOME for signing/keychain access.
- Godot's own automatic archive step can fail trying to use the real-home Xcode DerivedData. The script supplies an explicit `-derivedDataPath` and builds the archive directly; the generated project is complete before that step.

### Reproduce

```bash
cd /Users/mustafa/IdeaProjects/art-simulator
GODOT_BIN=/path/to/Godot \
GODOT_HOME=/path/to/isolated-godot-home-with-ios-template \
IOS_TEAM_ID=<apple-development-team-id> \
IOS_OUTPUT_DIR=/tmp/art-quality-audit/godot/r48-ios \
IOS_ARCHIVE_NAME=ART-Simulator-r20.xcarchive \
bash scripts/export_ios.sh
```

The script writes `godot-export.log` and `xcodebuild-archive.log` beside the output, verifies codesign and pack equality, and prints the `devicectl` install/launch commands for a connected device.

## Not established by this artifact

- Installation, launch or any runtime observation of r20 on a physical iPhone or simulator.
- Production distribution signing, App Store Connect upload, TestFlight or App Store review.
- iPhone frame pacing, thermal behaviour, battery use, audio listening or touch validation for r20.
- A production live-operations endpoint, real ads/IAP, or completion of the remaining release blockers.

---

## Historical artifacts (superseded)

**r19** was built on 29 December with the Text & UI Size build: pack 76,853,400 bytes, SHA-256 `015eff26011d40b60f06cff8286f21f967bb9092dee67b4b8ca1d76487822a12`, archive `/tmp/art-quality-audit/godot/r46-ios/ART-Simulator-r19.xcarchive`. It predates packaged licence notices and is superseded by r20. It was never installed.

**r18** was built on 29 December with the family-letters build: pack 76,852,456 bytes, SHA-256 `28db9e9bf10d44d8d3e7e67a1d33ad1737dc092d8eac889604586db99f9adcfc`, archive `/tmp/art-quality-audit/godot/r44-ios/ART-Simulator-r18.xcarchive`. It predates Text & UI Size and is superseded by r19. It was never installed.

**r17** was built on 29 December with the office build: pack 76,806,216 bytes, SHA-256 `fc4b42564f0793f85fa30adb929748830aec020f7f611a575c0157cde9093f06`, archive `/tmp/art-quality-audit/godot/r43-ios/ART-Simulator-r17.xcarchive`. It predates Surat dari Kampung and is superseded by r18. It was also never installed.

**r16** was built on 29 December from the pre-office seven-area tree: pack 76,780,748 bytes, SHA-256 `a0a9988cbeba62d0fb9475e6a9ad77222ceb78e64a18c27f812be2579227f7d0`, archive `/tmp/art-quality-audit/godot/r42-ios-script/ART-Simulator-r16.xcarchive`. It predates Kantor Agensi ART and is superseded by r17. It was also never installed.

**r15** was built 2026-12-28 and installed/launched on the physical iPhone 12 (iOS 27.2.1). Pack 74,601,232 bytes, SHA-256 `0ac22624afb70aa804a3cb5fa96978ccc0a7e33c3c4f3e534af1f5e701398da6`; archive `/tmp/art-quality-audit/godot/r9-ios/build/ios/ART-Simulator-r15.xcarchive`. It predates the 28–29 December gameplay and touch-scroll work and must not be used for current-feature validation. Its install is the only physical-device iOS evidence recorded so far.

For parity and release status, see [RELEASE_READINESS.md](RELEASE_READINESS.md).
