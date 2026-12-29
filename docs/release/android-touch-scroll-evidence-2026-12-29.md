# Android touch-scroll fix evidence — 29 December 2026

**Build under test:** `build/art-simulator-debug.apk`, 1.6.0 (versionCode 16), SHA-256 `6b7e0e28be83b1128cea8993d39c22bca112fad7cab1adedd25cc68c3508afba`. **Device:** clean arm64 AVD `art_r38`, Android 16 (API 36), 1280×720, SwiftShader. **Harness:** macOS arm64, Godot 4.7.2.

## Defect reproduced on earlier builds

On the Round 39 build (`559fe8c0…`) the in-game Menu/Settings list did not scroll when the touch drag started on a list button. Dragging the scrollbar thumb worked. The same failure was reproduced on PanelContainer-heavy Buku Warung cards until the card pass-through was added. A reverse Settings swipe and the SFX toggle were exercised during the fix iterations; the final run re-verified forward scrolling on the final APK. Button behavior for taps was not changed; the defect was in the touch drag path.

Before the fix (body swipe over the Settings list, still at the top):

![Settings did not scroll from a body drag before the fix](images/android-touch-before.jpg)

## Fix

- `godot/project.godot`: `gui/common/default_scroll_deadzone=30`. Godot's default 0 lets a short drag/touch be consumed as a press; 30 px keeps taps as taps while longer drags start scrolling.
- `main_game.gd`: modal-list Buttons use `MOUSE_FILTER_PASS`, then `_enable_drag_scroll_content()` recursively lets drags pass through modal/onboarding/phone cards and panels while leaving `LineEdit`, `TextEdit` and `Range` controls interactive for their own drags.
- The same pass-through is applied when onboarding and phone content is built. Practice drag boards were intentionally left interactive and are not converted.

No wheel, keyboard, scrollbar, focus or gamepad scrolling behavior was removed.

## Final-build validation

| Surface | Gesture / action | Result |
|---|---|---|
| Settings list | `input swipe 650 600 → 650 180`, 600 ms, starting on a Button | Scrolls to `PENGATURAN SISTEM` with normal active SFX/BGM toggles |
| Buku Warung | `input swipe 650 600 → 650 200`, 600 ms, starting on a card/Button | Reveals the `BUKU KASBON` section |
| Phone app grid | `input swipe 640 520 → 640 180`, 600 ms, starting on app tiles | Reveals the lower apps (Kamar, Buku Kasbon, Buku Cerita, Misi Harian, Prestasi, Profil, Peta, Panduan, Atur) |
| Phone app tile | Short tap after scrolling | Opens Buku Kasbon correctly |
| Onboarding | Short taps on Hijab and Koral | Both selections apply and the preview updates |
| Back | Overlay-close presses | Closed the overlays and exited Godot cleanly; logcat confirms `Force quitting Godot instance` |

The 1280×720 onboarding content fits without a scroll range, so only its tap behavior and the smaller-layout pass-through were implemented; no scroll claim is made for this viewport.

After the fix (body swipe on the same Settings list):

![Settings scrolled to the system section by body drag after the fix](images/android-touch-settings-1.6.0.jpg)

Buku Warung scrolled by body drag:

![Buku Warung scrolled to the debt section by body drag](images/android-touch-warung-1.6.0.jpg)

Phone app grid scrolled by body drag:

![Phone app grid scrolled to lower apps by body drag](images/android-touch-phone-1.6.0.jpg)

## TDD and gate coverage

- TDD block 108 covers the 30 px project deadzone, ScrollContainer inheritance, the four shared scroll surfaces, Buttons passing drags, the recursive card/panel pass-through, and preservation of LineEdit/TextEdit/Range controls.
- The strict gate remains **11/11 suites green**; final count **2,736 passed, 0 failed**, with the audio bank at 138 generated + 138 imported assets.
- The whole final run logged `[ART audio] backend=imported_ogg imported_bank_assets=138` and no `Fatal signal`, `SIGSEGV`, `FATAL EXCEPTION`, `SCRIPT ERROR` or missing-bank lines.

## Limits

- This is emulator evidence. Physical-touch confirmation on low/mid-range Android devices is still required and is recorded as task **A5** in the [human validation kit](HUMAN_VALIDATION_KIT.md).
- Headless synthetic drag simulation did not reproduce Android's GUI capture path reliably, so the touch behavior is validated on-device rather than by a simulated headless gesture.
- The practice overlay fit at 1280×720; its drag boards are intentionally not converted to pass-through.
