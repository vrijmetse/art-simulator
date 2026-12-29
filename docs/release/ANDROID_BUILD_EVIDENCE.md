# Android debug build evidence

**Status:** current installable development/test artifact, **not a store release**. It is signed with Godot's generic debug key and must not be distributed to players.

**Validated:** 2026-12-29 on macOS 27.3.1 / arm64 and a cached Android 16 (API 36) arm64 AVD. The current **Round 52** artifact was installed over the previous debug build and runtime-checked. It adds the **accessibility and narration slice** while keeping Posyandu Melati, the project-authored character motion in all 15 GLBs and the packaged Fraunces OFL and DejaVu notices. The run opened Settings from the title, scrolled to the accessibility controls, saw **Bacakan UI: Mati** enabled with Google TTS, toggled it to **Aktif**, and confirmed the saved `"read_aloud": true` survived a force-stop; the original save was restored byte-for-byte afterward. Launch logged the imported OGG bank with no fatal or script errors. Round 50 remains the runtime evidence for the nine-place map, Posyandu Melati and the saved perfect growth record. Round 46 remains the evidence for the Settings body-swipe to **Ukuran Teks & UI**, the 100%→130% cycle and restart persistence; Round 44 covers saved-day home, Kantor Agensi ART, the Papan Karier board, the phone-grid body-swipe, Surat Kampung and a real reply; Round 40 carries clean-AVD onboarding, Warung Bu Tini, Settings/Buku Warung swipes and audio toggles.

![Round 52 current APK: Android Settings with Bacakan UI enabled and persisted](images/android-accessibility-r52.jpg)

## Artifact

The reproducible local output of `scripts/export_android.sh` is `build/art-simulator-debug.apk` (git-ignored).

| Field | Value |
|---|---|
| SHA-256 | `a310cdece0e4fc25d5c54436ea54cb44ee7c41ce13aef3a87093ae58c2c267a2` |
| Size | 134,327,243 bytes (128 MiB) |
| Package | `id.co.shr.artsimulator` |
| Version | `1.6.0` / versionCode `16` |
| min / target SDK | `24` / `36` |
| App label | ART Simulator |
| ABI payload | `arm64-v8a` and `armeabi-v7a` libgodot libraries |
| Declared permission | `android.permission.INTERNET` |
| Signature | APK Signature Scheme v2 and v3; one signer |
| Debug certificate | `CN=Godot, OU=Godot Engine, O=Stichting Godot, C=NL` |
| Debug certificate SHA-256 | `88e4856966fc7e4473a4905895be8820ab9f62bea927390bdd148a0c361c1bbf` |
| Audio path | `ArtAudioBank` imported OGG backend; **138** imported streams packed in the APK |
| New content | Round 52: native screen-reader semantics, live announcements, opt-in Read UI Aloud narration and OS reduce-motion support; Round 50: Posyandu Melati, the ninth walkable area, with its stage and daily Papan Tumbuh growth board; Round 49: project-authored Idle, Jump, Talk, Turn_L and Walk motion in all 15 character GLBs; Round 46: Text & UI Size (100/115/130%); earlier: Kantor Agensi ART, Papan Karier and Surat dari Kampung |

The export script writes the hash alongside the APK in `build/art-simulator-debug.apk.sha256`. The certificate is the same as the earlier debug builds, so this APK can replace them on a test device.

The pre-export TDD run on the final build reported: **GODOT TDD RESULT: 2890 passed, 0 failed.**

## Toolchain provenance

| Component | Identity |
|---|---|
| Godot engine | 4.7.2.stable.official.ed1daf0bf |
| Godot macOS archive | `c58a24e31d720be9d62f60cb5627c4e695fb72f21b0cfe1bc9ccaa9a3b3ba63e` |
| Godot macOS executable | `c7cccbf8fb143e34e02fd6521e09be2c2b974f0d5db080b19071c9c570718ccf` |
| Official export templates archive | `f298490b8d44d934be425a5a65a51bf15f422428b229a06a6e11d9ffea248011` |
| Template bundle | `4.7.2.stable` |
| Android SDK build tools | 36.0.0 |
| Java | OpenJDK 21 |

## Runtime defect found and resolution

The previous 28 December smoke only verified the title screen and the opening of onboarding. It did **not** complete onboarding.

Completing onboarding on the 29 December guard build exposed a native Android crash:

- `Fatal signal 11 (SIGSEGV)` in the `AudioTrack` thread;
- stack through `AudioDriverOpenSL::_buffer_callback` and Godot's `AudioStreamPlaybackWAV` mixing path;
- reproducible on a clean arm64 AVD as soon as generated audio was unlocked after onboarding;
- matching the known Godot issue [#126555](https://github.com/godotengine/godot/issues/126555) for generated in-memory WAV playback on Android.

**Resolution in this build:** the temporary Android mute guard is removed. `ArtAudioPlatform` now routes Android to the imported OGG bank; it never falls back to generated WAV on that platform.

- All **138** catalog streams are pre-rendered offline from the original `ArtAudioSynth` and committed as OGG Vorbis under `godot/assets/audio/bank/`: 18 legacy cues, 6 music base themes, 12 synchronized music stems, 8 ambience beds, 46 foley cues and 48 character barks.
- `ArtAudioBank` loads those imported streams on Android, marks music/ambience loops as looping, and returns null for a missing asset rather than reintroducing the generated-WAV crash.
- Desktop and iOS keep the generated PCM path unchanged.
- The Settings SFX/BGM toggles are enabled again; there is no Android-specific muted label or explanatory guard card.
- `scripts/build_audio_bank.py` reproduces the 138-asset bank (1.40 MiB of OGG; 138 `.oggvorbisstr` resources and the manifest are packed in the APK). `godot/tools/audio_bank_export.gd` dumps the source PCM from `ArtAudioSynth`.
- Debug builds print one startup line for QA: `[ART audio] backend=imported_ogg imported_bank_assets=138`.
- TDD block 107 checks all 138 asset paths, OGG types, loop flags, synchronized music stems, build-time peak metadata, routing and the desktop generated fallback. The strict gate's audio audit also validates the imported bank.

This is a real Android audio path, not a mute workaround. It is still **not a human audio pass**: listening, mix and physical-device audio remain open.

## Touch scrolling fix

On the Round 39 build, an `adb shell input swipe` over the Settings list did not scroll it, while dragging the scrollbar thumb did. The same capture affected PanelContainer cards and the phone app grid. Godot 4.7.2 lets a child Button or PanelContainer (`MOUSE_FILTER_STOP`) consume the drag before the ScrollContainer sees it; the default touch scroll deadzone was 0.

- `godot/project.godot` now sets `gui/common/default_scroll_deadzone=30`, so short taps remain taps while a longer drag scrolls.
- Modal-list Buttons use `MOUSE_FILTER_PASS`; `_enable_drag_scroll_content()` recurses through modal, onboarding and phone list content so cards and panels pass drags, while `LineEdit`, `TextEdit` and `Range` controls keep their own drags. Practice drag boards were intentionally left interactive.
- TDD block 108 covers the project deadzone, ScrollContainer inheritance, the four shared scroll surfaces, the pass-through and the preserved interactive controls.
- Round 40-build validation: body swipes now scroll **Settings**, **Buku Warung** (to the Buku Kasbon section) and the **phone app grid** (to lower apps); a short phone-app tap still opens Buku Kasbon, and onboarding Hijab/Koral taps still apply. The practice overlay was opened and fit at 1280×720. Round 44 re-ran the phone-grid body swipe; the Round 46 current build re-ran the Settings body swipe. Buku Warung has remained Round 40 evidence since that run.
- The previously recorded "body swipe over modal list does not scroll" finding is fixed on the emulator. Physical-touch confirmation remains task A5 in the human validation kit.

Method, before/after captures and exact gestures are in [android-touch-scroll-evidence-2026-12-29.md](android-touch-scroll-evidence-2026-12-29.md).

## Device/emulator smoke — current Round 52 build

- Built with `scripts/export_android.sh`: pre-export **2,890 TDD assertions**; v2/v3 APK signatures verified; SHA-256 `a310cdec…`, **134,327,243 bytes**.
- Verified the packaged licence notices are still inside the APK: `assets/assets/fonts/Fraunces-OFL.txt` and `assets/licenses/DejaVu-LICENSE.txt` appear in the APK zip listing.
- Installed with `adb install -r` on the existing cached `art_r38` AVD and launched `id.co.shr.artsimulator/com.godot.game.GodotAppLauncher`. The process stayed alive; startup logged `[ART audio] backend=imported_ogg imported_bank_assets=138`; no fatal signal, `FATAL EXCEPTION` or `SCRIPT ERROR` appeared.
- Opened Settings from the title screen and body-dragged the modal to the System Settings section. The new **Bacakan UI: Mati** control was present and enabled, confirming the emulator exposes a system TTS voice through Google TTS (package `com.google.android.tts`). The **Read UI Aloud** setting uses the system TTS voice; native screen-reader names and live regions are independent of it.
- Tapped **Bacakan UI**. The rebuilt Settings screen showed **Bacakan UI: Aktif**; the device save recorded `"read_aloud": true`; the setting survived a force-stop. No fatal, script or TextToSpeech errors appeared in the log scan. **Actual spoken output was not human-listened to in this run**; screen-reader navigation and speech quality remain human validation work.
- Restored the original save byte-for-byte afterward; it matched SHA-256 `8326984b…`. Screenshot: [Android Settings with narration enabled](images/android-accessibility-r52.jpg).

### Earlier emulator smoke — Round 50 build

- Round 50 was the Posyandu Melati runtime check: built with pre-export **2,860 TDD assertions**, v2/v3 verified, SHA-256 `f8d6df87…`, **134,318,888 bytes**. It opened the nine-place map, entered **Posyandu Melati**, opened **Papan Tumbuh**, selected **Naik / Tetap / Turun** for Rafi, Salsa and Arya, saved a perfect record (**+4 XP / +3 mood**, records 3), then restored the original save byte-for-byte. Screenshots: [the saved growth board](images/android-posyandu-r50.jpg) and [the nine-place map](images/android-map-nine-areas-r50.jpg).

### Earlier emulator smoke — Round 46 build


- Cached AVD `art_r38`, Android 16 Google APIs image, `arm64-v8a`, 1280×720, 3 GB RAM, existing Day 1 save. Installed the Round 46 artifact with `adb install -r`; package/version stayed `id.co.shr.artsimulator`, `1.6.0`, versionCode `16`, target SDK 36.
- Launched `id.co.shr.artsimulator/com.godot.game.GodotAppLauncher`; the process stayed alive and startup logged `[ART audio] backend=imported_ogg imported_bank_assets=138`. No fatal signal, `FATAL EXCEPTION` or `SCRIPT ERROR` appeared in the launch-log scan.
- Opened Settings from the title screen and body-swiped the modal list to **PENGATURAN SISTEM**. This is the first current-build check of a real touch-scroll path since the Round 44 phone-grid swipe.
- Tapped **Ukuran Teks & UI** through **100% → 115% → 130%**. The modal and underlying HUD visibly scaled; force-stopped the app, relaunched and confirmed the title remained at 130%, proving saved `ui_scale` application at boot.
- Restored the original save byte-for-byte (SHA-256 `8326984b…`) after the check; the device copy remained unchanged on the final launch.
- Not re-run on this artifact: onboarding, the map/office, phone-grid body-swipe, Surat Kampung, Warung Bu Tini, Buku Warung, audio toggles. Round 44 and Round 40 remain the evidence for those paths; Round 46 adds the Settings scroll and text-size cycle.
- SwiftShader/software rendering remains the emulator GPU; the run is behavioural evidence, not performance evidence.

![Round 46 current APK: Text & UI Size at 130%](images/android-settings-large-text-1.6.0.jpg)

### Earlier emulator smoke — Round 44 build

- Cached AVD `art_r38`, Android 16 Google APIs image, `arm64-v8a`, 1280×720, 3 GB RAM, with an existing Day 1 save. This run was **not** a clean install and did not re-prove onboarding or the older Settings/Buku Warung swipes.
- Installed the current artifact with `adb install -r`; the package reports `id.co.shr.artsimulator`, version `1.6.0`, versionCode `16`, target SDK 36.
- Launched `id.co.shr.artsimulator/com.godot.game.GodotAppLauncher`; the activity resumed and the process stayed alive. Startup logged `[ART audio] backend=imported_ogg imported_bank_assets=138`.
- Continued the saved day, then opened the Neighborhood map and re-checked **Kantor Agensi ART** and its **Papan Karier** board: the office stage and board render in this build; the already-claimed consultation is still shown as disabled for that save.
- Opened the phone grid, body-swiped past the lower rows to reach the new **Surat Kampung** tile, and opened the app. With the uncompleted remittance goal it showed the locked state: **“Belum ada surat — Selesaikan target Kirim Kampung di Bank Desaku…”**. The body swipe and the tile tap both worked, confirming the current build retains the touch-scroll pass-through on the phone grid.
- For a controlled unlocked test, backed up the debug save, set the test-only remittance-complete/day-29 fields, and relaunched. The app showed **Surat 12 dari 12**, the `Kapan Mbak Pulang?` letter from Adik, both reply buttons and previous/next navigation with Next disabled. Pressing the first **reply** stored the choice, rendered the family response and moved HUD mood **75→77**. This was a seeded test save, not an organically earned playthrough.
- Restored the original save byte-for-byte (SHA-256 `8326984b…`). The whole-session log scan found no `Fatal signal`, `SIGSEGV`, `FATAL EXCEPTION` or `SCRIPT ERROR`.
- Not re-run on this artifact: full onboarding, Warung Bu Tini, Settings/Buku Warung body-swipes and audio toggles. Those remain the Round 40 clean-AVD evidence. The current build includes the same code; the phone-grid swipe was the only touch path re-run in Round 44.
- The emulator uses SwiftShader software rendering. Logcat reports `ASTC_4x4 not supported by hardware, converting to RGBA8` and shader-cache recompilation. These are non-fatal fallback warnings on a virtual GPU, not performance evidence. Activity launch timings are not claimed as performance results.

### Earlier clean-AVD evidence — Round 40 build

The superseded Round 40 artifact (SHA-256 `6b7e0e28be83b1128cea8993d39c22bca112fad7cab1adedd25cc68c3508afba`) was installed on a clean throwaway AVD. It completed **title → Mulai Baru → character creation → Mulai Kerja → home**, opened the guide and mother call, reached the seven-destination map and Warung Bu Tini, body-swiped **Buku Warung**, the **phone app grid** and **Settings**, confirmed normal SFX/BGM toggles, and opened Keahlian → Latihan Harian → the practice overlay before Back exited. Its whole-session scan had no fatal signal; `dumpsys media.audio_flinger` reported one active track (44.1 kHz stereo, 4012 frames ready, 0 underruns). Audio and touch evidence:

- [android-audio-bank-emulator-2026-12-29.md](android-audio-bank-emulator-2026-12-29.md)
- [android-touch-scroll-evidence-2026-12-29.md](android-touch-scroll-evidence-2026-12-29.md)

The raw excerpts and the method are recorded in [android-audio-bank-emulator-2026-12-29.md](android-audio-bank-emulator-2026-12-29.md).

![Round 44 current APK: home scene on the Android 16 emulator](images/android-home-1.6.0.jpg)

![Round 40 clean-AVD run: onboarding selections remain responsive after the drag pass-through change](images/android-onboarding-1.6.0.jpg)

![Round 43 current APK: Neighborhood map with eight destinations including Kantor Agensi ART](images/android-map-1.6.0.jpg)

![Round 43 current APK: Kantor Agensi ART on the Android 16 emulator](images/android-office-1.6.0.jpg)

![Round 43 current APK: Papan Karier before the daily consultation](images/android-office-board-1.6.0.jpg)

![Round 43 current APK: after the real consultation tap, XP 4, mood 68 and the button disabled for the day](images/android-office-consulted-1.6.0.jpg)

![Round 44 current APK: phone grid body-swiped to the new Surat Kampung app](images/android-phone-letters-1.6.0.jpg)

![Round 44 current APK: the letters app locked until the remittance goal is complete](images/android-letters-locked-1.6.0.jpg)

![Round 44 current APK: the seeded unlocked letter 12 from Adik](images/android-letters-1.6.0.jpg)

![Round 44 current APK: after replying, the family response is shown and mood moved 75 to 77](images/android-letters-replied-1.6.0.jpg)

![Round 40 clean-AVD run: Warung Bu Tini on the Android 16 emulator](images/android-warung-1.6.0.jpg)

![Round 40 clean-AVD run: normal Android Settings with SFX and BGM toggles active](images/android-audio-settings-1.6.0.jpg)

![Round 40 clean-AVD run: Buku Warung scrolled to the Buku Kasbon section by a body drag](images/android-touch-warung-1.6.0.jpg)

![Round 40 clean-AVD run: phone app grid scrolled to lower apps by a body drag](images/android-touch-phone-1.6.0.jpg)

## Superseded 29 December Round 43 build

The Round 43 build had SHA-256 `34fdb73f2310a028b9e96eeb84a8753a51c8859925c6cd9f0087b374462c6911` and added the Kantor Agensi ART stage, Papan Karier board, eight-destination map and real consultation validation. It is superseded by the current Round 44 build, which adds the 22nd phone app and family letters.

## Superseded 29 December Round 40 build

The imported-OGG + touch-scroll build had SHA-256 `6b7e0e28be83b1128cea8993d39c22bca112fad7cab1adedd25cc68c3508afba` (Round 40). It was the last artifact validated end to end on a clean AVD for onboarding, Warung Bu Tini, audio toggles, Buku Warung scrolling and the phone-grid/practice paths. It is superseded by the current Round 44 build, which adds Kantor Agensi ART and the Surat Kampung family letters.

## Superseded 28 December artifact

The earlier debug artifact had SHA-256 `024d0009e78a4309a3e38a5ab2e1ba83caba8f1a85eb0c73dad9a4f9fbdb332e`. Its smoke reached the title screen, onboarding opening and Privacy & Data Center, but did not complete onboarding, so it missed the audio crash.

## Superseded 29 December guard artifact

The temporary-guard artifact had SHA-256 `5f3b5ce32382ccbc06225fccb6b96c07886a0d4f53c1c860e13f0a9532b3a24f`. It completed onboarding, home, map and Warung Bu Tini with generated Android audio muted. It is superseded by the 29 December imported-OGG build above.

## Superseded 29 December audio-bank artifact

The Round 39 imported-OGG artifact had SHA-256 `559fe8c09f9f66bcc172e3547f3900ab0471cac1ef20121099f08f1c01969887`. It restored Android audio but still needed the scrollbar thumb for modal/card lists. It is superseded by the current touch-scroll build above.

## Not established by this artifact

- Human listening quality, mix balance, device speakers, headphones or Bluetooth on Android.
- Physical-touch confirmation of the emulator-validated list scrolling on low/mid-range Android devices.
- Installation, launch, performance or long-session stability on a physical Android device.
- A production-signed APK, Android App Bundle, installed/runtime-validated current iOS archive or Play/App Store submission.
- On-device end-to-end live-ops traffic through the Account & Cloud UI.
- Store metadata, privacy/terms publication, content rating or legal clearance of the release asset ledger (the inventory is complete, all 823 assets are cleared for provenance, and the font notices are packaged; legal and health-copy review are still required).
- Human playtest validation; use [HUMAN_VALIDATION_KIT.md](HUMAN_VALIDATION_KIT.md) and record results separately.

The debug certificate above is Godot's generic key. A distinct production keystore, release-signing configuration, store account ownership, physical/human audio and touch validation and a signed-release audit remain release blockers.
