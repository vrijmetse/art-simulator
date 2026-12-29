# Work handoff — ART Simulator

**Snapshot:** 2026-12-29, after Round 52. **Goal remains active and the objective is not complete.**

## Current verified state

- TDD: **2,890 passed, 0 failed**.
- Final gate: **11/11 offline suites** plus `suite_7_live_web`, hence **12/12 suites green** in `/tmp/art-quality-audit/r52-web-gate.json`; Vitest 48, **Python 23**, live-ops 25, smoke pass.
- UI/layout: **1,151 controls**, zero violations at the four standard viewports, plus **576 controls** in two 130% large-text passes with zero violations; contrast **1,013**, worst **4.54**; ID/EN LQA pass.
- Performance: **ten stages**, **5.6 ms average / 10.7 ms p95** hidden-window in the final 12-suite Web-enabled gate; worst 600 draw calls, 174,968 primitives, 149.4 MB texture VRAM.
- Captures: **51/51** scenes.
- Audio audit: **138 generated streams plus 138 imported OGG bank assets**, both green. Android plays the imported bank; desktop/iOS keep the generated synth.
- Source: **90 production GDScripts / 34,191 lines**; `main_game.gd` 11,459 lines; 628 `_t()` call sites. Character motion: all seven clips project-authored; `Clean`/`Celebrate` from `build_characters.py`, and `Idle`/`Jump`/`Talk`/`Turn_L`/`Walk` rebuilt by `rebuild_character_motion.py` in Round 49.
- Android test APK: current **Round 52** debug build, **1.6.0 / versionCode 16**, built 29 December, SHA-256 `a310cdece0e4fc25d5c54436ea54cb44ee7c41ce13aef3a87093ae58c2c267a2`, 134,327,243 bytes, Godot debug certificate. It adds the accessibility/narration slice while keeping **Posyandu Melati**, the project-authored character motion in all 15 GLBs and the Fraunces OFL and DejaVu notices. Installed on cached AVD `art_r38`; Settings showed **Bacakan UI: Mati** enabled with Google TTS, toggled it to **Aktif**, and the saved `"read_aloud": true` survived force-stop; the original save was restored byte-for-byte (SHA-256 `8326984b…`); startup logged `[ART audio] backend=imported_ogg imported_bank_assets=138` with no fatal/script errors. The Round 50 build remains the device evidence for the nine-place map, Posyandu Melati and a saved perfect record; Round 46 remains the runtime evidence for the body-swipe to **Text & UI Size**, the 100%→130% cycle and restart persistence; Round 44 remains evidence for saved-day home, the office, the phone-grid swipe, Surat Kampung and the seeded reply. The Round 40 clean-AVD build retains onboarding, Warung Bu Tini, Settings/Buku Warung swipes and audio-toggle evidence.
- iOS test archive: current **r23**, built and codesign-verified 29 December with `scripts/export_ios.sh`, Release arm64, Personal Team `TKRZU4477P`, pack 76,724,596 bytes, SHA-256 `445a5f1bab36591009804bd9d6d4599e2a07f0fdb1f8bff8ee2d1b04ef289668`. It includes the accessibility/narration slice, Posyandu Melati, the project-authored character motion and the packaged Fraunces/DejaVu notices. **Not installed or launched**; the device still has the stale r15 pack. See [IOS_BUILD_EVIDENCE.md](release/IOS_BUILD_EVIDENCE.md).
- Web build: tracked `web-dist/` refreshed 29 December from the Round 52 tree; `index.pck` 74,913,668 bytes (54,531,687 bytes gzip wire), 906 PCK files, desktop S3TC/BPTC VRAM set, Android OGG bank excluded, the accessibility/narration slice, Posyandu Melati, project-authored character motion and Fraunces/DejaVu notices included. Final Web-enabled gate 12/12 in `/tmp/art-quality-audit/r52-web-gate.json`; the Round 46 bundle run opened Settings, cycled **Text & UI Size** to 130% and confirmed persistence after reload with zero console errors. The Round 44 bundle remains the evidence for title → onboarding → home → phone grid → Surat Kampung. **Not production-deployed; no mobile-Web VRAM or human/visual review.** See [WEB_BUILD_EVIDENCE.md](release/WEB_BUILD_EVIDENCE.md).
- Public deletion route: the reference live-ops service now serves a self-contained bilingual **`GET /delete-account`** page (sign-in → optional JSON export → second password entry → irreversible confirmation → `POST /v1/account/delete`), with a configurable `ART_SUPPORT_CONTACT` and no-store/nosniff/CSP/frame-denial headers. Two new Python tests were added for this route (the suite is now **23** after the Round 47 provenance checks), and a clean local Playwright run covered sign-in, export, checkbox-gated deletion and post-delete login 401; the Python test covers wrong-password 403. **It is reference-only and not published at production HTTPS**, so public deployment, a real contact, policy/store links and a deletion SLA remain Gate 13 work.
- Release asset provenance: [ASSET_PROVENANCE_LEDGER.md](release/ASSET_PROVENANCE_LEDGER.md) inventories **823** non-generated files under `godot/assets` (822 asset entries + 1 licence text), with SHA-256 hashes in [ASSET_PROVENANCE_LEDGER.json](release/ASSET_PROVENANCE_LEDGER.json). **All 823 are cleared, with zero unresolved entries and no open provenance blockers.** All seven clips in the 15 character GLBs are project-authored: `Clean`/`Celebrate` from `build_characters.py`; `Idle`/`Jump`/`Talk`/`Turn_L`/`Walk` from `rebuild_character_motion.py`, which replaced the upstream third-party capture in Round 49. Both font notice texts are packed in the Web PCK, Android APK and iOS r23 PCK. `python3 scripts/asset_provenance.py --check --release` passes. This is a complete evidence inventory, not legal clearance.
- Accessibility: **Read UI Aloud / Bacakan UI** is an opt-in `read_aloud` save setting (default off) that speaks modal titles, dialogue, toasts and the focused control through the OS TTS voice via `ArtAccessibility`; modal titles, toasts and dialogue are polite screen-reader live regions, and the modal close button, dialogue control and HUD energy/mood bars have accessible names. OS reduce-motion is honoured. A windowed macOS probe found 180 voices including Indonesian (chosen `com.apple.voice.super-compact.id-ID.Damayanti`); Android showed the control enabled with Google TTS and persisted `read_aloud=true`. Headless has no TTS feature, so the control is disabled and labelled unavailable there. Human screen-reader, narrator-listening and browser-TTS validation are still missing; colour-vision modes and haptics remain open. See [Settings](release/images/settings-large-text.png) and [Android Settings](release/images/android-accessibility-r52.jpg).
- Parity scorecard: **6 PASS / 7 PARTIAL / 2 FAIL** across 15 gates. Gates 13 and 15 remain FAIL. The goal is active.

## Latest delivered slice — accessibility/narration foundation (Round 52)

Round 52 adds an accessibility layer without changing the story, art direction or single-Godot path. It couples native screen-reader semantics and live regions with an opt-in system-voice narrator and OS reduce-motion support; every behavior is covered by TDD and source guards, while human assistive-technology validation remains required.

### Implementation

- Added `godot/src/core/accessibility.gd` (`ArtAccessibility`, 101 lines): pure helpers for speech cleaning (BBCode and decorative-glyph removal, ` · ` read as a comma, whitespace collapse, exact **280-character** cap with `...`), voice selection by locale with `id` → `en` → any fallback, TTS availability, system-voice speaking/stopping, accessible-name derivation, OS flag parsing and the four OS preferences.
- Added save field `read_aloud` (default false) in `progression.gd`, sanitized as a boolean in `save_store.gd`.
- `main_game.gd`: a `_refresh_system_accessibility()` cache; viewport `gui_focus_changed` → `_on_gui_focus_changed`; `_speak_ui()` (requires `read_aloud`, suppressed in smoke/capture, **500 ms** duplicate guard, delegates to `ArtAccessibility.speak`); narration of modal titles, toasts and every dialogue line; accessibility names and polite live regions on `_modal_title`, `_toast_lbl` and `_dlg_body`, localized names/descriptions on the modal close button and dialogue control, and names on the HUD energy and mood bars. `_reduce_motion_enabled()` now honors the OS reduce-motion preference.
- Settings gained **Bacakan UI / Read UI Aloud** directly after Reduce Motion. With no system voice the button is disabled and reads `Bacakan UI: Suara sistem tidak tersedia` / `Read UI Aloud: No system voice`; otherwise it toggles On/Off, persists `read_aloud`, and turning it off stops speech. Reduce Motion is shown as **On (System)** and locked while the OS requests it.
- Added TDD block **#113** (**30 new assertions**, total **2,890**) covering speech cleaning/truncation, voice selection, accessible naming, OS flag helpers and preference keys, `read_aloud` defaults/sanitize/roundtrip, a runtime `main_game` OS-reduce-motion toggle test, live regions/bar names, the Settings narrator control, and source assertions for the narrator/OS/accessibility wiring. No prior test was weakened.
- Updated `README.md`, `AGENTS.md`, release readiness, Web/Android/iOS evidence, the parity report, `METRICS.json` and the [human validation kit](release/HUMAN_VALIDATION_KIT.md). Rebuilt **Web**, **Android** and **iOS r23**. Added `docs/release/images/android-accessibility-r52.jpg` and refreshed `docs/release/images/settings-large-text.png` with the enabled narrator control. No new asset under `godot/assets`; provenance remains **823/823 cleared**.

### Verification

- **Final Web-enabled gate: `/tmp/art-quality-audit/r52-web-gate.json` — 12/12 suites green.** TDD **2,890**; Vitest 48; Python **23**; live-ops 25; smoke pass; UI **1,151 + 576 large-text controls / 0 violations**; contrast **1,013 / worst 4.54**; **ten-stage** performance **5.6 ms avg / 10.7 ms p95**, 600 draw calls, **174,968** primitives, 149.4 MB texture VRAM. Captures **51/51 unique**.
- Windowed macOS probe: `FEATURE_TEXT_TO_SPEECH=true`, 180 voices, Indonesian **com.apple.voice.super-compact.id-ID.Damayanti** selected, English voices available; headless correctly reports no TTS feature. UI-only audit: 1,151 standard + 576 large-text controls, 0 layout violations, 1,009 contrast checks (the full gate's 1,013 includes the modal states), worst 4.54.
- Android APK: **134,327,243 bytes**, SHA-256 `a310cdec…`, v2/v3 verified, TDD 2,890; installed and launched on cached AVD `art_r38`. On Settings, **Bacakan UI: Mati** was enabled with Google TTS; tapping it set **Aktif** and the device save recorded `"read_aloud": true`; it survived force-stop with no fatal/script/TextToSpeech errors. The original save was restored byte-for-byte (SHA `8326984b…`). Actual spoken audio was not human-listened.
- iOS **r23**: archive `/tmp/art-quality-audit/godot/r52-ios/ART-Simulator-r23.xcarchive`; pack **76,724,596 bytes**, SHA-256 `445a5f1b…`; TDD 2,890; codesign verified; both notices present. Not installed; device still has stale r15.
- Web PCK: **74,913,668 bytes**, **906 files**, SHA-256 `c0612a4e…`, gzip wire **54,531,687 bytes**, 4G ETA 36.35 s, cold load **18.51 s**; `suite_7_live_web` passed with zero console/HTTP errors. `index.html` SHA `293f6d02…`; service worker SHA `bc778c0a…`; wasm/js unchanged.
- Capture guard: the first Round 52 windowed capture run returned the same title frame for all 51 scenes despite `QA_VIS_SAVED` lines; a second clean run produced **51/51 unique hashes** and the expected Settings frame. Always verify uniqueness after a capture rerun; a hidden-window redraw can fail transiently. The state and windowed probes ruled out a game-state/title regression.

### Limitations and next

- No human has used a screen reader, listened to the narrator or tested the OS reduce-motion preference on any platform. Browser screen-reader exposure and browser TTS availability were not exercised. Colour-vision modes and haptics remain absent. Gate 8 stays **PARTIAL**; Gate 15 stays **FAIL**.
- The narrator uses the system voice; its quality, pronunciation and latency depend on the device's installed TTS engine. It narrates modal titles, dialogue, toasts and focused controls, not the whole UI or the 3D world. Screen-reader roles are derived from Godot node types; Godot exposes names/descriptions/live regions, not a custom role property.
- TTS availability differs by context: headless CI shows the narrator disabled, the windowed macOS probe and the Android emulator show it enabled. Validate on physical devices before promising availability.
- Gate 13 remains **FAIL** for production signing, legal/store metadata, production deployment of the reference deletion page, legal review of the inventory and production-signed mobile builds. Parity remains **6 PASS / 7 PARTIAL / 2 FAIL**; the objective is not complete.

## Previous delivered slice — Posyandu Melati, the ninth walkable area (Round 50)

Round 49 closed the last provenance blocker. Round 50 adds an original neighborhood health post and its daily child-growth recording activity, taking the world from eight to nine walkable areas while keeping the original-art story and all existing tests.

### Implementation

- Added `godot/src/core/posyandu.gd` (`ArtPosyandu`): ten rotating days × three children = **30 illustrative child records** with last-month and today's weights, weight-derived Naik/Tetap/Turun trends, five bilingual health notes, a daily recorded-today guard, tiered rewards (all correct +4 XP/+3 mood, two correct +2/+2, zero or one +1/+1), a three-observation count per visit capped at 99,999, and the `posyandu_day`/`posyandu_records` save fields.
- Added `godot/src/scenes/posyandu_stage.gd` (`ArtPosyanduStage`): original banner, KARTU TUMBUH board, standing child scale, records desk, hand-washing station, toy corner and low waiting bench built over the shared interior room shell. The room's existing furniture is hidden with the same pattern as the office.
- Added `godot/src/ui/posyandu_board.gd` (`ArtPosyanduBoard`): a responsive three-card board; each card shows age, last month's and today's weight and a cycle button for Naik/Tetap/Turun. Save is disabled until all three are chosen, then the board emits the answer array. A recorded day replaces the controls with correct-trend feedback and the saved-record count; bilingual copy covers ID/EN, and the board fits all four viewports and both 130% passes.
- Wired the area into `godot/src/scenes/main_game.gd`: street portal, map action, `_enter_posyandu_mode`, `_open_posyandu_modal`, `_record_posyandu`, lighting/mode/HUD handling, the daily log entry and a `Papan Tumbuh` portal. Save defaults/sanitizers are in `progression.gd`/`save_store.gd`; the map in `portraits.gd` now lists nine places plus five district tiers.
- Added a TDD block #112 (43 new assertions) for the core rotation/trends/tips, save fields and sanitizer, reward tiers, mood cap, same-day lock, map node, stage, interactive ID and EN boards and source wiring. Child weight data and notes are illustrative, not medical advice; recorded in AGENTS and PRODUCT_BOUNDARIES.
- Extended `qa_metrics.gd` with `_enter_posyandu_mode` in the performance list and `posyandu` in the UI/contrast/LQA modal loops; added two captures (stage, board). Rebuilt **Web**, **Android** and **iOS r22**; no new assets under `godot/assets`, so the provenance ledger remains **823/823 cleared**.
- Added docs evidence images `docs/release/images/posyandu-melati.jpg`, `posyandu-board.jpg`, `android-posyandu-r50.jpg` and `android-map-nine-areas-r50.jpg`. No Godot audio or existing UI source changed outside the new area and its board.

### Verification

- **Final Web-enabled gate: `/tmp/art-quality-audit/r50-web-gate.json` — 12/12 suites green.** TDD **2,860**; Vitest 48; Python **23**; live-ops 25; smoke pass; UI **1,147 + 574 large-text controls / 0 violations**; contrast **1,012 / worst 4.54**; **ten-stage** performance **6.7 ms avg / 9.3 ms p95**, 600 draw calls, 174,728 primitives, 149.4 MB texture VRAM. Captures **51/51**.
- Provenance: `python3 scripts/asset_provenance.py --check --release` still passes; **823/823 cleared, zero unresolved, zero blockers.** No new asset file was added.
- Web PCK: **74,905,896 bytes**, **904 files**, SHA-256 `a84fb807…`, gzip wire **54,523,059 bytes**, 4G ETA **36.35 s**. `suite_7_live_web` passed with zero console/HTTP errors.
- Android APK: **134,318,888 bytes**, SHA-256 `f8d6df87…`, v2/v3 verified; installed and launched on cached AVD `art_r38`. The saved game opened **Peta** (nine places), entered **Posyandu Melati**, opened **Papan Tumbuh**, selected **Naik / Tetap / Turun** for Rafi, Salsa and Arya, saved, and saw **“Tepat 3 dari 3 · +4 XP · +3 semangat”** with **Catatan tumbuh tersimpan: 3**; HUD mood rose 68→71. The original save was restored byte-for-byte to SHA-256 `8326984b…`. No fatal/script errors.
- iOS **r22**: archive `/tmp/art-quality-audit/godot/r50-ios/ART-Simulator-r22.xcarchive`; pack **76,716,840 bytes**, SHA-256 `a6fcb4cb…`; TDD 2,860; codesign verified; both notices present. Not installed; device still has stale r15.
- Live UI: the new board and 14-node map pass the four-viewport, contrast and ID/EN LQA sweeps and both 130% large-text passes.

### Limitations and next

- The Posyandu weight records, five health notes and the growth-recording board are **illustrative game content, not medical advice** and contain no real child data. Human/cultural/health-copy review is still required.
- The activity is a daily three-child trend classification board, not a simulated physical weighing workflow. Its clarity, reward pacing and the 30-record rotation need human playtest review.
- The current Android touch-scroll evidence remains Round 46 for Settings, Round 44 for the phone-grid swipe and Round 40 for Buku Warung; Round 50 added the new area path but did not repeat those gestures.
- Gate 13 remains **FAIL** for production signing, legal/store metadata, production deployment of the reference deletion page, legal review of the inventory and production-signed mobile builds. Gate 15 remains **FAIL** with zero human sessions; Gate 8 remains PARTIAL. Parity remains **6 PASS / 7 PARTIAL / 2 FAIL**; the objective is not complete.

## Earlier delivered slice — project-authored character motion; provenance fully cleared (Round 49)

Round 48 closed the font-notice packaging blocker. The only remaining provenance blocker was the five third-party motion-capture clips embedded in all 15 character GLBs. No upstream licence evidence exists, so Round 49 replaced them with project-authored procedural motion instead of claiming rights the project does not hold. All 823 release assets are now cleared and `python3 scripts/asset_provenance.py --check --release` returns 0.

### Implementation

- Added `godot/blender/rebuild_character_motion.py` (Blender 4.0.2, the exporter version that produced the current assets). For each self-contained `char_*.glb` it removes the five imported actions/NLA tracks, authors deterministic keyframes for `Idle` (200 frames), `Walk` (26), `Talk` (47), `Jump` (52) and `Turn_L` (22) on the shared 22-bone rig with the same durations and in-place root, and re-exports the GLB.
- `Clean` and `Celebrate` remain the project-authored clips from `build_characters.py`. Meshes, textures, materials, skin, node names and the armature scale are unchanged. The originals are backed up at `/tmp/art-quality-audit/original-char-glbs/` (not tracked).
- Rebuilt all 15 GLBs. Each was validated to have exactly seven animations with 66 channels and the expected durations; node/material/image/texture counts and names match the originals, with only a two-vertex exporter drift in one primitive.
- Updated `scripts/asset_provenance.py`: all seven clips are project-authored, the `charkit_motion` source and `character-motion-licence` blocker are gone, character metadata names both generator scripts, and any future unresolved asset raises an `unresolved-asset-rights` blocker. The ledger now reports **823 files, 823 cleared, 0 unresolved, 0 open blockers, release_ready=True**.
- Strengthened `tests/test_asset_provenance.py`: the ledger must stay fully cleared, all 15 characters must carry the exact seven project-authored clips with a generator mapping, the generator file must exist, and `charkit_motion`/`character-motion-licence` may not return. Python remains **23** tests.
- Rebuilt **Web**, **Android** and **iOS r21**; the 49-scene capture run passed. Added the motion evidence sheet at `docs/release/images/character-motion-r49.png` and the Round 49 Android title screenshot at `docs/release/images/android-title-r49-1.6.0.jpg`.
- Updated `README.md`, `AGENTS.md`, `CREDITS.md`, `docs/release/RELEASE_READINESS.md`, `docs/release/ANDROID_BUILD_EVIDENCE.md`, `docs/release/WEB_BUILD_EVIDENCE.md`, `docs/release/IOS_BUILD_EVIDENCE.md`, the parity report and `METRICS.json`. No Godot gameplay, audio or UI source changed.

### Verification

- **Final Web-enabled gate: `/tmp/art-quality-audit/r49-web-gate.json` — 12/12 suites green.** TDD **2,817**; Vitest 48; Python **23**; live-ops 25; smoke pass; UI **1,123 + 562 large-text controls / 0 violations**; contrast **995 / worst 4.54**; nine-stage performance **5.2 ms avg / 9.2 ms p95**, 600 draw calls, 174,944 primitives, 148.8 MB texture VRAM. Captures **49/49**.
- Provenance: `python3 scripts/asset_provenance.py --check` passes; `--check --release` returns 0. **823/823 cleared, zero unresolved, zero blockers.**
- Web PCK: **74,877,300 bytes**, **898 files**, SHA-256 `e4d6d1b3…`, gzip wire **54,496,428 bytes**, 4G ETA 36.33 s. `suite_7_live_web` passed with zero console/HTTP errors.
- Android APK: **134,289,733 bytes**, SHA-256 `0bb19b84…`, v2/v3 verified; installed and launched on cached AVD `art_r38`, title rendered the new Idle motion, imported-OGG log, no fatal/script errors, original save hash unchanged; both notices remain in the APK.
- iOS **r21**: archive `/tmp/art-quality-audit/godot/r49-ios/ART-Simulator-r21.xcarchive`; pack **76,688,244 bytes**, SHA-256 `dd4b18af…`; TDD 2,817; codesign verified; both notices present. Not installed; device still has stale r15.
- Visual review: front and side frames of every new clip were rendered with Blender Workbench. The walk shows opposite arm/leg swing, knee flex and weight shift; the idle has breathing and weight shift; talk uses a raised right-hand gesture; the jump has anticipation, apex, landing and recovery; Turn_L is head-led and settles at 90°. The Android title rendered the new Idle clip.

### Limitations and next

- These five clips are **procedural, not the former motion capture**. Their feel has been reviewed only in static frames and the emulator title screen; no human playtest or blind review exists. The live walk cycle's stride and the talk/jump timing need human feel review against the previous motion.
- `build_characters.py` still contains the legacy `KEEP_MH_CLIPS` mapping for raw char-kit inputs. The shipped GLBs contain no third-party motion; after any character rebuild always run `rebuild_character_motion.py` and regenerate the ledger (recorded in `AGENTS.md`).
- Gate 13 remains **FAIL** for production signing, legal/store metadata, production deployment of the reference deletion page, legal review of the inventory and production-signed mobile builds. Gate 15 remains **FAIL** with zero human sessions; Gate 8 remains PARTIAL. Parity remains **6 PASS / 7 PARTIAL / 2 FAIL**; the objective is not complete.

## Earlier delivered slice — font notices packaged in every release artifact (Round 48)

Round 47's ledger left two provenance blockers. Round 48 resolved the packaging blocker: the full Fraunces OFL and DejaVu font licence texts are now inside the built Web PCK, Android APK and iOS r20 PCK. The remaining blocker is the character-motion licence.

### Implementation

- Moved the DejaVu licence into the Godot project at `godot/licenses/DejaVu-LICENSE.txt`; the Fraunces notice remains at `godot/assets/fonts/Fraunces-OFL.txt`.
- Added `include_filter="assets/fonts/Fraunces-OFL.txt,licenses/DejaVu-LICENSE.txt"` to the Web, Android and iOS export presets, so the notices are packed as non-resource files.
- Updated `scripts/asset_provenance.py` to verify the tracked Web PCK actually contains both project paths. Each notice records `web_pck_included`; `package-third-party-notices` is now emitted only when a notice is missing. The generator still reports **823 files**, **808 cleared**, **15 unresolved**, and now **one** open blocker.
- Updated the provenance test to require both notices in the Web PCK. Python remains **23 tests**.
- Rebuilt **Web**, **Android** and **iOS r20**. Verified the notice paths inside the Web PCK (`assets/fonts/Fraunces-OFL.txt`, `licenses/DejaVu-LICENSE.txt`), the Android APK (`assets/assets/fonts/Fraunces-OFL.txt`, `assets/licenses/DejaVu-LICENSE.txt`) and the iOS PCK. The game/audio/UI source did not change.
- Updated CREDITS, README, AGENTS, release readiness, Web/Android/iOS evidence, the parity report and `METRICS.json`.

### Verification

- **Final Web-enabled gate: `/tmp/art-quality-audit/r48-web-gate.json` — 12/12 suites green.** TDD **2,817**; Vitest 48; Python **23**; live-ops 25; smoke pass; UI **1,123 + 562 large-text controls / 0 violations**; contrast **995 / worst 4.54**; nine-stage performance **6.8 ms avg / 10.1 ms p95**, 599 draw calls, 173,472 primitives, 148.8 MB texture VRAM.
- Web PCK: **75,055,812 bytes**, **898 files**, SHA-256 `55c8a8e7…`, gzip wire **54,677,954 bytes**. `suite_7_live_web` passed; the PCK contains both notices.
- Android APK: **134,469,957 bytes**, SHA-256 `8ca98f01…`, v2/v3 signatures verified; installed and launched on cached AVD `art_r38`, imported-OGG log, no fatal/script errors, original save hash unchanged. APK contains both notices. Round 46 runtime evidence covers Settings and Text & UI Size.
- iOS **r20**: archive `/tmp/art-quality-audit/godot/r48-ios/ART-Simulator-r20.xcarchive`; pack **76,866,756 bytes**, SHA-256 `9eb9218b…`; TDD 2,817; codesign verified; both notices are in its PCK. Not installed; device still has stale r15.
- Provenance: `python3 scripts/asset_provenance.py --check` passes; `--check --release` returns non-zero with only `character-motion-licence`. `notices_packaged_in_web_pck` is **true**.

### Limitations and next

- The only provenance blocker left is the **third-party motion licence** for Idle, Jump, Talk, Turn_L and Walk in all 15 character GLBs. Obtain written evidence or replace the clips. The MakeHuman geometry itself is CC0.
- Gate 13 remains **FAIL** for production signing, legal/store metadata, production deployment of the deletion page, the character-motion rights and production-signed builds. Gate 15 remains **FAIL** with zero human sessions; Gate 8 remains PARTIAL. Parity remains **6 PASS / 7 PARTIAL / 2 FAIL**; the objective is not complete.

## Earlier delivered slice — Release asset provenance ledger (Round 47)

Round 46 added the accessibility setting; the next release blocker that could be advanced without external credentials or human testers was asset provenance. Round 47 built the first exhaustive, hash-checked ledger for the Godot release and made the remaining rights problem explicit instead of leaving it as a generic "credits incomplete" note. No game code or release artifact changed.

### Implementation

- New `scripts/asset_provenance.py` scans every non-generated source file under `godot/assets/`, records its size, SHA-256, category, licence family and upstream source, and classifies it by stable path rules plus builder and GLB-embedded metadata. It supports `--write`, `--check` and `--check --release`; the release check fails while blockers remain.
- New generated ledger:
  - [ASSET_PROVENANCE_LEDGER.json](release/ASSET_PROVENANCE_LEDGER.json) — full per-file inventory (823 entries with SHA-256 and notes).
  - [ASSET_PROVENANCE_LEDGER.md](release/ASSET_PROVENANCE_LEDGER.md) — readable source-family, category, unresolved, blocker and notice summary.
- Result: **823 files** (822 asset entries plus one licence text) — **808 cleared**, **15 unresolved**, **2 open blockers**. The 15 are the character GLBs; the MakeHuman/char-kit **geometry and bundled assets are CC0**, but the embedded `Idle`, `Jump`, `Talk`, `Turn_L` and `Walk` clips are third-party motion capture whose redistribution rights are not documented by the upstream char-kit/npcforge project. `Clean` and `Celebrate` were synthesized by the project and are not part of that blocker.
- The ledger maps environment composites to their CC0 inputs — Kenney packs (Furniture Kit, City Kit Suburban, Car Kit), Quaternius Stylized Nature, Poly Haven textures — and project-generated geometry/textures; character textures and 40 project-rendered portraits are MakeHuman-derived; audio, lightmaps, UI art, vehicles and generated textures are project-original.
- Added the official DejaVu font licence text at [DejaVu-LICENSE.txt](../godot/licenses/DejaVu-LICENSE.txt) alongside the existing Fraunces OFL text, and updated [CREDITS.md](../CREDITS.md) with MakeHuman, char-kit, Kenney, Quaternius, Poly Haven, DejaVu and the two explicit unresolved blockers.
- New `tests/test_asset_provenance.py`: two tests verify the ledger matches the tree, every SHA-256 is current, every entry has a source/licence, the only unresolved entries are the 15 character GLBs, the unresolved clip set is exact, and both licence notices exist. Python suite is now **23 tests**.
- The full `godot/assets` inventory is deliberately scoped to the Godot release. The legacy `public/` TypeScript prototype and the local git-ignored `.rea-warung-life/` competitor extraction are not part of the release build; the provenance ledger records that boundary.

### Verification

- `python3 scripts/asset_provenance.py --check` passes; `--check --release` returns non-zero with the two expected blockers (this is intentional and prevents a false clearance).
- Python: **23 tests pass** (`python3 -m unittest discover -s tests -p 'test_*.py'`), including the two provenance tests.
- **Final Web-enabled gate: `/tmp/art-quality-audit/r47-web-gate.json` — 12/12 suites green.** TDD **2,817** (unchanged), Vitest 48, Python 23, live-ops 25, smoke pass; UI **1,123 + 562 large-text controls / 0 violations**, contrast **995 / worst 4.54**, nine-stage performance **5.2 ms avg / 9.5 ms p95**, 599 draw calls, 185,481 primitives, 148.8 MB texture VRAM.
- **No game/audio/UI artifact changed this round.** The current Android APK (`038c21d8…`, 134,465,699 bytes), Web bundle (`index.pck` 75,042,456 bytes; gzip wire 54,672,162 bytes) and iOS r19 archive (`015eff26…`, 76,853,400 bytes) remain the Round 46 builds. Captures remain **49/49**.

### Limitations and next

- **Character motion rights are unresolved.** This is a real Gate 13 blocker: obtain written licence evidence from the upstream char-kit/npcforge motion source, or replace the five imported clips with project-authored animation. Until then, do not treat the 15 character GLBs as fully licensed even though their MakeHuman geometry is CC0.
- **Font notices are not yet packed** in the current PCK/APK/IPA. The Fraunces OFL and DejaVu texts exist in the repo and are recorded as blocker `package-third-party-notices`; the release packaging step must ship them.
- Gate 13 remains **FAIL**. Gate 15 remains **FAIL** with zero human sessions. Gate 8 remains PARTIAL. The parity tally remains **6 PASS / 7 PARTIAL / 2 FAIL** across 15 gates; the objective is not complete.

## Earlier delivered slice — Text & UI Size accessibility setting (Round 46)

Round 45 advanced release compliance; the next actionable gap was accessibility. Round 46 adds a **Text & UI Size** setting that scales the whole Godot interface without new assets, keeping the ART story, one implementation and original-art boundaries intact.

### Implementation

- New `ui_scale` save field (`"100"` default; allowed `"100"`, `"115"`, `"130"`) in `Progression.create_player_save` and `SaveStore.sanitize`; missing or invalid values fall back to 100%.
- New `ArtSettings` helpers `sanitize_ui_scale`, `next_ui_scale` and `apply_ui_scale` (sets the window's `content_scale_factor` to 1.0 / 1.15 / 1.30).
- Settings → System Settings gained **Ukuran Teks & UI / Text & UI Size**, cycling 100% → 115% → 130% → 100%, saving immediately, applying the new scale and reopening the modal.
- Main game applies the saved scale at boot, from the setting, and after **Reset Career Save**.
- TDD block 111 adds **18 assertions** covering the allowed values, sanitizer fallback, cycle order, new-save/sanitizer/round-trip persistence, source wiring, direct `content_scale_factor` application and live application through an instantiated game.
- QA extends the existing home/onboarding/all-modal/phone/practice layout sweep with **two 130% viewports** (desktop 1280×720 and portrait 390×844), exposing `large_text_viewports`, `large_text_scale` and `large_text_buttons_checked` separately from the standard four-viewport count.
- The market balance label is now named and scoped out of the LQA price heuristic (like the existing phone-shop balance exclusion), so a fresh save with Rp 0 balance is not misreported as a Rp 0 price; price checks remain.
- New deterministic capture (49th): `qa_vis_settings_large_text_1280.png` → [settings-large-text.png](release/images/settings-large-text.png). Android and Web runtime screenshots: [Android large text](release/images/android-settings-large-text-1.6.0.jpg), [Web large text](release/images/web-settings-large-text-1.6.0.jpg), [Web title after reload](release/images/web-title-large-text-1.6.0.jpg).

### Verification

- **TDD: 2,817 passed, 0 failed** (18 new assertions).
- **Final Web-enabled gate: `/tmp/art-quality-audit/r46-web-gate.json` — 12/12 suites green.** TDD 2,817; Vitest 48; Python 21; live-ops 25; smoke pass; UI **1,123 controls / 0 violations**, plus **562 controls in two 130% large-text passes / 0 violations**; contrast **995 / worst 4.54**; ID/EN LQA pass; nine-stage performance **5.3 ms avg / 9.0 ms p95**, 600 draw calls, 185,479 primitives, 148.8 MB texture VRAM; Web PCK budget pass; `suite_7_live_web` pass.
- **Captures: 49/49**; the new Settings capture shows the control in English at 130%.
- **Current Android APK** (SHA-256 `038c21d8…`, 134,465,699 bytes, v2/v3 signature verified) launched on cached AVD `art_r38`; the real Settings body-swipe reached Text & UI Size, 100%→130% visibly enlarged the modal and HUD, and a force-stop/relaunch retained 130%. The emulator save was restored byte-for-byte to SHA-256 `8326984b…`. The current build was not re-checked for the older map/office/phone-swipe/letters paths; Round 44 remains that evidence.
- **Current Web bundle**: `index.pck` **75,042,456** bytes, 896 files, SHA-256 `11d353701dfe9a86ba0c849f947403026948962f61bd24567e61eecf7e9b2288`; gzip wire **54,672,162** bytes; `index.html` SHA `514edb72…`; service worker `11b52a47…`; wasm/js unchanged. Final gate 12/12. Playwright opened Settings, cycled to 130% and confirmed persistence after reload with zero console errors.
- **Current iOS r19**: `/tmp/art-quality-audit/godot/r46-ios/ART-Simulator-r19.xcarchive`; pack 76,853,400 bytes, SHA-256 `015eff26011d40b60f06cff8286f21f967bb9092dee67b4b8ca1d76487822a12`; TDD 2,817; codesign verified. **Not installed** (iPhone unavailable; simulator template still x86_64-only). Device still has stale r15.

### Limitations and next

- The scale is capped at **130%**; this is not a full accessibility solution. Screen-reader/assistive-technology support, color-vision options, haptics and human accessibility review remain open. Gate 8 remains PARTIAL.
- No human validation was added; Gate 15 remains FAIL with zero human sessions. Gate 13 remains FAIL; production signing, legal/contact fields, deletion-page deployment, live operations and production Web deployment remain open.
- The parity tally remains **6 PASS / 7 PARTIAL / 2 FAIL** across 15 gates.

## Earlier delivered slice — public account-deletion route (Round 45, release compliance)

Round 44 added the family letters; the release blocker that could be advanced without a store account, legal review or a physical device was the missing public web deletion route. Round 45 implemented it on the **reference live-ops service**. No game code or Android/Web/iOS artifact changed this round.

### Implementation

- New `services/live_ops/public/delete-account.html`: a self-contained bilingual (English/Indonesian) page for account holders who cannot open the game. It signs in through `/v1/auth/login`, optionally downloads the account JSON export from `/v1/me/export`, requires the password again and a checkbox confirming irreversible deletion, then calls `POST /v1/account/delete`. It clears the login password after sign-in, keeps the bearer token only in page memory (not localStorage), disables deletion until confirmation, shows the local-save disclaimer, and includes an inline favicon.
- Modified `services/live_ops/server.py`: `SERVICE_VERSION` is **1.1.0**; `PUBLIC_DIR` locates the page; `LiveOpsHTTPServer` and `create_server` accept `support_contact`; `GET /delete-account` (and `/delete-account/`) substitutes `{{SUPPORT_CONTACT}}`, returns 500 if the page file is missing, and adds `Referrer-Policy: no-referrer`, `X-Frame-Options: DENY` and a CSP alongside the existing no-store/nosniff headers. `--support-contact` / `ART_SUPPORT_CONTACT` configures the real contact; the CLI prints the page URL. Without a configured contact the page shows a visible warning instead of a fake address.
- Modified `tests/test_live_ops.py`: the test server uses `support_contact="privacy@example.test"`; two new tests cover the served HTML, headers, contact substitution and no-contact warning, and the page's register → login → export → wrong-password 403 → POST deletion → invalid-token flow. **Python is now 21 tests.**
- Updated `services/live_ops/README.md`, `docs/release/RELEASE_READINESS.md`, `docs/release/DATA_SAFETY_WORKSHEET.md`, `docs/release/PRIVACY_POLICY_DRAFT.md`, the parity report, `METRICS.json`, `AGENTS.md`, `README.md` and this handoff.

### Verification

- **Python: 21 tests pass** (`python3 -m unittest discover -s tests -p 'test_*.py'`).
- Local reference service at `127.0.0.1:8790` with `ART_SUPPORT_CONTACT=privacy@example.test`: a clean Playwright Chromium run passed sign-in, exported a JSON file (keys `analytics_event_count, cloud_save, entitlements, exported_at, ok, purchases, service, user`), confirmed the delete button enables only after the checkbox, deleted the account and showed the success state with **zero console errors**. A fresh-account re-run confirmed the same; a post-delete login returned **401 `invalid_credentials`**. The first run's only console item was a favicon 404, fixed by the inline icon.
- Evidence: [step 1](release/images/public-delete-page.jpg), [confirmation step](release/images/public-delete-step2.jpg) and [success](release/images/public-delete-success.jpg).
- **No game/audio/UI code changed:** TDD remains **2,799**, captures remain **48/48**, and the Round 44 Android, Web and iOS artifacts and hashes remain current. The final 12-suite Web-enabled re-run after the server/test changes passed **12/12** in `/tmp/art-quality-audit/r45-web-gate.json`: TDD **2,799**, Python **21**, UI **1,119 controls / 0 violations**, contrast **994 / worst 4.54**, nine-stage performance **6.6 ms avg / 9.3 ms p95**, 600 draw calls, 173,472 primitives, 148.8 MB texture VRAM.

### Limitations and next

- The route is **implemented and locally tested, not deployed**. The reference server is plain HTTP; production needs HTTPS/TLS, a real `ART_SUPPORT_CONTACT`, privacy-policy/store-listing links, and a documented deletion SLA. Gate 13 remains FAIL; this does not replace legal review, production signing, store metadata or the production-signed builds.
- Actual account deletion removes the online account, cloud save, analytics and purchase records; the local device save remains. The page says this explicitly and offers export before deletion.
- No human validation was added; Gate 15 remains FAIL. Human sessions are still zero.

## Earlier delivered slice — Surat dari Kampung family letters (Round 44)

Round 43 added the career office; the remittance story still had no continuing family life after the first Rp 150.000 goal. Round 44 added **Surat dari Kampung** (Letters Home): a 22nd phone app with twelve authored bilingual letters, reply choices and family responses. It targets the audit's largest content gap — localizable narrative volume — without copying the benchmark.

### Feature

- New `godot/src/core/village_letters.gd` (`ArtVillageLetters`): **12 letters** from Ibu and Adik, each with two bilingual reply choices and two family responses (24 replies). Max letter body is 327 characters; every string has ID/EN copy.
- **Unlock cadence:** letters stay locked until `kirim_kampung` completes; the first letter arrives that day, then one every **2 days** (all 12 by day +22 after completion). This extends the 18-day chat feed and gives the post-remittance arc a long tail.
- **Reader board** (`godot/src/ui/village_letters_board.gd`): one letter at a time, sender, body, two reply buttons, previous/next navigation, replied state with the chosen reply and family response, and a clear locked state. `+2 mood` for a reply, once per letter; reply does not change money.
- **Unread badge:** unlocking raises the HP badge; opening the reader marks all unlocked letters seen. `unread_count` feeds the existing HUD phone badge.
- **Save schema/sanitizer:** `remittance_completed_day`, `letters_seen_count`, `letters_replied`; `WishlistStory.send_remittance` records completion day; existing completed saves migrate to the current day; invalid letter IDs/reply indexes are dropped; an incomplete remittance save cannot retain letter progress.
- **New original phone icon** `app_letters.png` (clay envelope with wax seal) generated by `scripts/generate_ui_icons.py`; PHONE_APPS now has **22 apps** with unique icons.
- `README`, Android/Web/iOS evidence, release readiness, validation kit, parity report and `METRICS.json` updated. New deterministic capture [village-letters.png](release/images/village-letters.png), plus Android and Web phone-grid/letters evidence screenshots.
- **Files changed:** new `godot/src/core/village_letters.gd` (+ `.uid`), `godot/src/ui/village_letters_board.gd` (+ `.uid`), `godot/assets/ui/app_letters.png` (+ `.import`); modified `godot/src/scenes/main_game.gd`, `godot/src/core/progression.gd`, `godot/src/core/save_store.gd`, `godot/src/core/wishlist_story.gd`, `godot/tests/run_tests.gd`, `godot/tests/qa_metrics.gd`, `godot/tests/capture_qa_scenes.gd`, `scripts/generate_ui_icons.py`; refreshed Android/Web/iOS artifacts; new/updated evidence images; the current-state docs listed above.

### Verification

- **TDD: 2,799 passed, 0 failed** (37 new assertions in block 110: letter content, unlock timing, unread/mark-seen, reply once/+2 mood, locked/invalid replies, save tampering/migration, reader board ID/EN/replied/locked states, app registration and source wiring). Existing guards for the 21-app registry and icon coverage were updated to **22**, not removed.
- **Final Web-enabled gate: `/tmp/art-quality-audit/r44-web-gate.json` — 12/12 suites green.** TDD 2,799; Vitest 48; Python 19; live-ops 25; smoke pass; UI **1,119 controls / 0 layout violations**; contrast **994 / worst 4.54**; ID/EN LQA pass; nine-stage performance **4.9 ms avg / 9.2 ms p95**, 600 draw calls, 185,467 primitives, 148.8 MB texture VRAM; Web PCK budget pass; `suite_7_live_web` pass.
- **Captures: 48/48**; new [village-letters.png](release/images/village-letters.png). The letters board was added to the four-viewport UI/contrast and ID/EN LQA sweeps via a fixture with all twelve unlocked; the phone-grid sweep now includes 22 apps.
- **Current Android APK**, SHA-256 `75258a741e64d63133d6e1cb72d0e991843ff0b44ac0de697683c49662bdd092`, 134,461,603 bytes: installed on cached AVD `art_r38`; launch, saved-day home, map/office/Papan Karier, phone-grid body-swipe to Surat Kampung, locked state and a **seeded** remittance-complete/day-29 save showing letter 12/12 and a real reply (family response, HUD mood 75→77) all passed. The original emulator save was restored byte-for-byte. No fatal/script errors; startup logged the imported OGG bank. The clean-AVD onboarding, Warung Bu Tini, Settings/Buku Warung swipes and audio-toggle evidence remains Round 40; the current build's phone-grid swipe was re-run.
- **Current Web bundle**: `index.pck` **75,041,512** bytes, 896 files, SHA-256 `0251e0d765b48de762fbfe7a3542e014762664ec21a07bc048652a4c5d4e27c8`; gzip wire **54,671,271** bytes; `index.html` hash `227a92f6…`; service worker hash `2fe36eba…`; final gate 12/12. Playwright reached title → onboarding → home → phone grid → Surat Kampung and confirmed the locked state. Web audio remains generated PCM.
- **Current iOS r18**: `/tmp/art-quality-audit/godot/r44-ios/ART-Simulator-r18.xcarchive`; pack 76,852,456 bytes, SHA-256 `28db9e9bf10d44d8d3e7e67a1d33ad1737dc092d8eac889604586db99f9adcfc`; TDD 2,799; codesign verified. **Not installed** (iPhone remained unavailable; simulator template still x86_64-only). Device still has stale r15.

### Limitations and next

- The letters were verified by TDD, rendered capture, the gate, browser and Android runtime; **no human editorial, tone, cultural or native-language review** exists. The Android unlocked run used a seeded test save, not an organically completed playthrough.
- No human playtest, physical controller, human audio, physical Android device or blind visual review; Gate 15 remains FAIL. Gate 13 remains FAIL; production signing/store/legal/licence, live operations and production Web deployment remain open.
- Parity remains **6 PASS / 7 PARTIAL / 2 FAIL** across 15 gates. The eight-environment floor is met at its lower bound; localizable volume (now 609 `_t()` sites plus data-authored content) still trails the 8,967-entry benchmark, and world breadth remains 8 walkable areas + 5 tier contexts vs 15.
- Use the [human validation kit](release/HUMAN_VALIDATION_KIT.md) step 11 to check the letters reader/reply on a physical build.

## Earlier delivered slice — Kantor Agensi ART, the eighth walkable area (Round 43)

Round 43 added an original ART career-services office, closing the audit's 8–10-environment floor at its lower bound while keeping the benchmark boundary intact. Android, Web and iOS development artifacts were rebuilt so none silently predates the office.

### Gameplay and world

- New `godot/src/core/career_office.gd` (`ArtCareerOffice`): office config, seven bilingual career tips rotating by day, once-per-day `consult(save, day)` giving **+4 XP / +3 mood**, and a summary of active tier, XP to next tier, certification count and the next certification's requirements.
- New `career_office_day` save field (default 0, sanitized non-negative, round-trip/tamper covered). A second same-day consultation is rejected.
- New responsive **Papan Karier** board in `godot/src/ui/career_office_board.gd`: career, certification, daily-tip and consultation cards; disabled, relabelled button after the daily claim; ID/EN copy.
- New original stage set in `godot/src/scenes/career_office_stage.gd`: sign, career board, certificate frames, desk, ledger, nameplate, telephone, waiting chair, filing cabinet, binders and plant from original geometry over the shared interior shell; base living/kitchen/plant clutter is hidden.
- **Kantor Agensi ART** opens from a street portal and the Neighborhood map (action `office`) and exits back to the street. The map now has **eight destinations** and uses a 4-column desktop / 2-column narrow grid.
- Interior lighting, adaptive music, ambience, HUD action label, portal routing, save handling, mode fallbacks and the smoke route include the office.

### Verification

- **TDD: 2,762 passed, 0 failed** (block 109 covers core logic, tips, geometry, sanitizer, board signal/disabled state in both locales and source integration). This adds 26 assertions to the previous 2,736.
- **Final Web-enabled gate: `/tmp/art-quality-audit/r43-web-gate.json` — 12/12 suites passed.** TDD 2,762; Vitest 48; Python 19; live-ops 25; smoke pass; UI **1,095 controls / 0 violations**; contrast **981 / worst 4.54**; LQA pass; nine-stage performance **4.9 ms avg / 8.4 ms p95**, 600 draw calls, 173,472 primitives, **148.8 MB** texture VRAM; `suite_2_assets` Web PCK budget pass; `suite_7_live_web` pass.
- **Captures: 47/47**; new [career-office.png](release/images/career-office.png) and [career-office-board.png](release/images/career-office-board.png). The final capture count is 47 PNG scenes.
- **Current Android APK** is rebuilt (29 December) and runtime-checked on cached AVD `art_r38`: launch, saved-day home, eight-destination map, office, Papan Karier and the real consultation button (XP 0→4, mood 65→68, button disabled for the day); process stayed alive; logcat had no fatal/script errors and logged `[ART audio] backend=imported_ogg imported_bank_assets=138`. The clean-AVD onboarding/touch/audio-toggle run remains the Round 40 artifact; those gestures were not re-run.
- **Current Web bundle** is rebuilt and passes the interactive Playwright path: title → Mulai Baru → character creation → Mulai Kerja → home, then map → Kantor Agensi ART; no console errors. Live-web: PCK 74,995,288 bytes (890 files), gzip wire 54,625,946 bytes, canvas 1280×463, mobile CSS canvas 390×844, cold load 17.0 s, zero console/HTTP errors.
- **Android:** `build/art-simulator-debug.apk`, 134,415,998 bytes, SHA-256 `34fdb73f2310a028b9e96eeb84a8753a51c8859925c6cd9f0087b374462c6911`; TDD 2,762 pre-export; v2/v3 debug signature verified. Evidence and new captures: [ANDROID_BUILD_EVIDENCE.md](release/ANDROID_BUILD_EVIDENCE.md).
- **Web:** tracked `web-dist/` rebuilt; `index.pck` SHA-256 `324d2832e3949385187b49fb6fc4845523cbb3f97e3a33e194128485c6ab6ff2`; `index.html` SHA-256 `d4a73920663f10f0499b3e462d3a476a40ea0c280f97be26a0bc39efea392e65`. Evidence: [WEB_BUILD_EVIDENCE.md](release/WEB_BUILD_EVIDENCE.md).
- **iOS:** r17 archive at `/tmp/art-quality-audit/godot/r43-ios/ART-Simulator-r17.xcarchive`; Release arm64; pack 76,806,216 bytes, SHA-256 `fc4b42564f0793f85fa30adb929748830aec020f7f611a575c0157cde9093f06`; TDD 2,762; codesign verified. **Not installed or launched** — the physical iPhone (r15 stale) remained unavailable and the simulator template is still x86_64-only. Evidence: [IOS_BUILD_EVIDENCE.md](release/IOS_BUILD_EVIDENCE.md).

### Files changed this round

- New: `godot/src/core/career_office.gd`, `godot/src/scenes/career_office_stage.gd`, `godot/src/ui/career_office_board.gd` and their generated `.gd.uid` sidecars; tracked `docs/release/images/career-office.png` and `career-office-board.png`, plus Android office/map and Web map/office captures.
- Modified: `godot/src/scenes/main_game.gd`, `godot/src/core/portraits.gd`, `godot/src/core/progression.gd`, `godot/src/core/save_store.gd`, `godot/tests/run_tests.gd`, `godot/tests/qa_metrics.gd`, `godot/tests/capture_qa_scenes.gd`.
- Rebuilt: `web-dist/` (tracked), `build/art-simulator-debug.apk` (git-ignored), iOS r17 archive (local, untracked).
- Updated: `README.md`, `AGENTS.md`, this handoff, `docs/release/RELEASE_READINESS.md`, `docs/release/HUMAN_VALIDATION_KIT.md`, `docs/release/ANDROID_BUILD_EVIDENCE.md`, `docs/release/WEB_BUILD_EVIDENCE.md`, `docs/release/IOS_BUILD_EVIDENCE.md`, the parity `REPORT.md` and `METRICS.json`.

### Still open from this slice

- No human playtest, physical Android device/touch/audio, physical iPhone r17 install, human career-balance/copy review or blind visual review. Gate 15 remains FAIL.
- The current Android build did not re-run onboarding, Warung Bu Tini, audio toggles or body-swipe gestures; those remain evidence for the Round 40 artifact. The current iOS r17 archive is not installed.
- Production signing/store/legal/licence work, live operations and production Web deployment remain open. Gate 13 remains FAIL; the parity tally remains **6 PASS / 7 PARTIAL / 2 FAIL**.

## Earlier delivered slice — Current iOS r16 development archive (Round 42)

Round 41's Web build is current and the Android debug build is current, but the last installed iPhone pack was the 28 December r15 build, which predates the post-r15 gameplay, touch and audio work. Round 42 built a current **r16** development archive and made the process reproducible.

### Build

- Generated the iOS Xcode project from the current tree with Godot 4.7.2 using a temporary Personal Team ID, then restored `godot/export_presets.cfg` to its empty `application/app_store_team_id`.
- Applied the documented Godot 4.7.2 template shim (`SDL_IsIPad`/`SDL_IsAppleTV`, upstream PR #123903) to the generated `dummy.cpp`.
- Archived Release arm64 for `generic/platform=iOS` with Xcode 27.0 and Apple Development identity `Apple Development: abiieez@gmail.com (JUXR27P7D4)`, team `TKRZU4477P`.
- Current artifact: `/tmp/art-quality-audit/godot/r42-ios-script/ART-Simulator-r16.xcarchive`; app binary 63,341,344 bytes; app bundle 135 MiB; pack **76,780,748 bytes**, SHA-256 **`a0a9988cbeba62d0fb9475e6a9ad77222ceb78e64a18c27f812be2579227f7d0`**.
- Codesign verified; archived PCK matches the fresh export byte-for-byte; archive `Info.plist` reports 1.6.0/16, `id.co.shr.artsimulator`, arm64, team `TKRZU4477P`.

### Reproducible script

- New `scripts/export_ios.sh`: requires `IOS_TEAM_ID`; runs Godot import + TDD, temporarily substitutes the team, runs the iOS export, restores the preset, applies the SDL shim, runs `xcodebuild archive` with an explicit `-derivedDataPath`, verifies codesign and pack equality.
- The default HOME has no iOS template. `GODOT_HOME` selects a home containing the 4.7.2 template for Godot commands while `xcodebuild` keeps the real HOME for signing.
- End-to-end script run: TDD **2,736 passed, 0 failed**, archive succeeded, preset restored byte-for-byte. Logs: `/tmp/art-quality-audit/r42-ios-script.log`, `/tmp/art-quality-audit/godot/r42-ios-script/` (`godot-export.log`, `xcodebuild-archive.log`).

### Verified and not verified

- **Verified:** build reproducibility, TDD, arm64 Release archive, Personal Team signature, codesign strict verification, pack equality, preset restoration.
- **Not verified:** r16 install/launch, on-device audio/touch/performance, App Store distribution. At build time `xcrun devicectl` did not list the physical iPhone 12 ("iPhone 25") as available; the installed app remains the stale r15 pack.
- **Simulator blocked:** Godot 4.7.2's `ios-arm64_x86_64-simulator` `libgodot.a` is physically x86_64-only although its plist advertises arm64. The arm64 simulator link fails; the x86_64 build succeeds but `simctl` refuses it on the Apple Silicon host. Do not repeat unless the template changes.
- Evidence: **`docs/release/IOS_BUILD_EVIDENCE.md`**. No gameplay code, Android/Web artifact, or gate suite changed in this round; latest gate report remains `/tmp/art-quality-audit/r41-web-gate2.json` (12/12).

### Files changed this round

- New: `scripts/export_ios.sh`, `docs/release/IOS_BUILD_EVIDENCE.md` (r16 evidence with r15 history), `/tmp` iOS archive and logs (not tracked).
- Updated: `README.md`, `AGENTS.md`, `docs/WORK_HANDOFF.md`, `docs/release/RELEASE_READINESS.md`, `docs/release/HUMAN_VALIDATION_KIT.md`, the parity `REPORT.md` and `METRICS.json`.
- `godot/export_presets.cfg` was temporarily changed for the export and restored byte-for-byte; `application/app_store_team_id` is empty in source.

## Earlier delivered slice — Web export refresh and live-web QA (Round 41)

The tracked `web-dist/` export was stale (27 December, 768 PCK files) and `suite_7_live_web` had been skipped in recent gates. Round 41 refreshed the bundle with the current project and actually ran the live-web suite.

### Build

- Extracted the cached official 4.7.2 `web_nothreads_debug.zip`/`web_nothreads_release.zip` templates into the isolated build HOME; `scripts/export_web.sh` then ran import, TDD **2,736** and a release Web export.
- `godot/export_presets.cfg` Web preset: `for_desktop=true`, `for_mobile=false`; `assets/audio/bank/*` excluded. A dual desktop+mobile VRAM build was 111,330,036 bytes raw and correctly failed the **95 MB raw PCK guard**; rather than relaxing the guard, the Web build now carries the desktop S3TC/BPTC VRAM set (22.92 MB + 10.00 MB) and no mobile ETC2/ASTC set or Android OGG bank. Native Android/iOS builds remain the mobile targets.
- Final Web artifact: `index.pck` **74,969,820 bytes** (884 files; SHA-256 `18d39308b86ef25cf3a46b52932800f628903897f42cca77c7f2ab8689a826d4`), gzip wire **54,601,722 bytes**, `index.wasm` 39,514,754 bytes, `index.js` 279,815 bytes, `index.html` 5,580 bytes. Service worker has `skipWaiting` + `clients.claim`.

### QA harness and local delivery

- Added `scripts/serve_web.py`: a 127.0.0.1 static server that gzips PCK/WASM/JS/HTML and sends deterministic content headers for QA. Plain `http.server` sends the raw 75 MB PCK, unlike production gzip/brotli delivery.
- `scripts/qa_live_web.py`: ignores blank `about:blank`/new-tab targets, uses a real HOME for Chrome's Crashpad/network services while keeping the ephemeral Chrome profile in temp, adds `--enable-unsafe-swiftshader` for Chrome 159, and supports `ART_CHROMIUM_BIN` for machines where Playwright's Chrome for Testing is not on PATH.
- If the QA process runs with an isolated `HOME` on macOS, set `HERMES_REAL_HOME` to the real user home so Chrome can initialize.

### Verification

- **Web-enabled gate:** `/tmp/art-quality-audit/r41-web-gate2.json` — **12/12 suites passed**, adding `suite_7_live_web` to the 11 offline suites. TDD **2,736**, Vitest 48, Python 19, live-ops 25, smoke pass; UI 1,083 / 0 violations; contrast 962 / worst 4.54; audio 138 generated + 138 imported; performance 5.5 ms avg / 9.1 ms p95, 600 draw calls, 186,801 primitives; `suite_2_assets` raw PCK budget pass.
- **Live web result:** HTTP 200; gzip `index.pck` wire 54,601,722 bytes; PWA service worker 200 with `skipWaiting`/`clients.claim`; WebGL canvas 1280×463 in the headless window; cold load 16.22 s under local headless SwiftShader; mobile-emulation canvas CSS 390×844; zero console/runtime errors and zero HTTP ≥400 asset errors. 4G estimate for the gzipped PCK: 36.4 s at 12 Mbps.
- **Interactive browser smoke (Chrome for Testing 159, headless, 1280×720):** title → Mulai Baru → character creation → Mulai Kerja → home. Only SwiftShader performance warnings appeared; no runtime console errors. Screenshots: `docs/release/images/web-title-1.6.0.jpg`, `web-onboarding-1.6.0.jpg`, `web-home-1.6.0.jpg`.
- Evidence: **`docs/release/WEB_BUILD_EVIDENCE.md`**.
- **Limits:** not production-deployed; CDN/TLS/cache-header behavior, the service worker's production update/offline behavior, mobile-browser VRAM compatibility, visual-AI review and human Web playtest remain untested. The Web smoke is a browser interaction check, not Gate 15 validation. The Android APK was not changed this round.

### Files changed this round

- `godot/export_presets.cfg` (Web preset: desktop VRAM only, exclude Android bank).
- Tracked `web-dist/index.html`, `web-dist/index.pck`, `web-dist/index.service.worker.js` regenerated (`index.wasm`/`index.js` unchanged).
- `scripts/serve_web.py` new; `scripts/qa_live_web.py` hardened.
- New: `docs/release/WEB_BUILD_EVIDENCE.md`; new Web evidence images.
- Updated: README, AGENTS, release readiness, human validation kit, the parity `REPORT.md` and `METRICS.json`, this handoff.

## Earlier delivered slice — Android touch scrolling fixed (Round 40)

### Defect reproduced

The Round 39 build showed the in-game Menu/Settings list staying at the top after `adb shell input swipe 650 600 → 650 180`; dragging the scrollbar thumb worked. The same capture was reproduced on the PanelContainer-heavy Buku Warung board before the card pass-through. Godot's default touch scroll deadzone was 0, and both Buttons and PanelContainers default to `MOUSE_FILTER_STOP`, so the child control consumed the drag before the modal ScrollContainer saw it.

### Fix

- `godot/project.godot`: `gui/common/default_scroll_deadzone=30` (short taps remain taps; a longer drag scrolls).
- `godot/src/scenes/main_game.gd`: modal list Buttons use `MOUSE_FILTER_PASS`; `_enable_drag_scroll_content()` recursively lets drags pass through modal, onboarding and phone cards/panels. `LineEdit`, `TextEdit` and `Range` keep their own drags. Practice drag boards were intentionally left interactive and unchanged.
- TDD block 108: project deadzone 30, ScrollContainer inheritance, four shared scroll surfaces, Button pass-through, recursive card/panel pass-through, preservation of LineEdit/TextEdit/Range, and onboarding/phone calls.

### Verification

- TDD: **2,736 passed, 0 failed**; strict gate **11/11**; performance 5.4 ms avg / 8.5 ms p95; UI 1,083 / 0 violations; contrast 962 / worst 4.54; audio 138 + 138 imported.
- Final Android APK rebuilt and installed on clean AVD `art_r38` (Android 16 / API 36, arm64, 1280×720, SwiftShader), app data cleared, then one uninterrupted run:
  - title → Mulai Baru → character creation with Hijab and Koral selections → Mulai Kerja → home/mother call;
  - Settings body-swiped to the system section and back; normal active SFX/BGM toggles;
  - map → Warung Bu Tini → Buku Warung body-swiped to the Buku Kasbon section;
  - phone icon → app grid body-swiped to lower apps → Buku Kasbon opened → Keahlian → Latihan Harian → practice overlay;
  - Back closed overlays and exited Godot cleanly.
- Onboarding content fits at 1280×720, so no scroll range was exercised there; its pass-through and taps were verified (Hijab/Koral applied, preview updated).
- Device logs on the final build: `[ART audio] backend=imported_ogg imported_bank_assets=138`; whole-session scan had zero `Fatal signal`, `SIGSEGV`, `FATAL EXCEPTION`, `SCRIPT ERROR` or missing-bank lines; AudioFlinger showed one active 44.1 kHz stereo track (4012 frames ready, 0 underruns).
- Evidence: `docs/release/ANDROID_BUILD_EVIDENCE.md`, `docs/release/android-touch-scroll-evidence-2026-12-29.md`, `docs/release/android-audio-bank-emulator-2026-12-29.md`; images `android-touch-before.jpg`, `android-touch-settings-1.6.0.jpg`, `android-touch-warung-1.6.0.jpg`, `android-touch-phone-1.6.0.jpg`, plus refreshed title/home/map/warung/onboarding images.
- **Limits:** emulator only. Physical-touch confirmation on low/mid-range devices is still task A5 in the validation kit. Headless synthetic drag simulation did not reproduce Android's GUI capture reliably, so the on-device test is the evidence. Practice drag boards were not converted to pass-through.

### Files changed this round

- `godot/project.godot`, `godot/src/scenes/main_game.gd`, `godot/tests/run_tests.gd`.
- Rebuilt `build/art-simulator-debug.apk` (git-ignored).
- New: `docs/release/android-touch-scroll-evidence-2026-12-29.md`, new Android evidence images.
- Updated: `docs/release/ANDROID_BUILD_EVIDENCE.md`, `docs/release/android-audio-bank-emulator-2026-12-29.md`, `docs/release/HUMAN_VALIDATION_KIT.md`, `docs/release/HUMAN_VALIDATION_RESULTS_TEMPLATE.md`, `docs/release/RELEASE_READINESS.md`, `docs/release/IOS_BUILD_EVIDENCE.md`, `README.md`, `AGENTS.md`, this handoff, the parity `REPORT.md` and `METRICS.json`.
- Removed: unused `docs/release/images/android-audio-sfx-off-1.6.0.jpg`.

## Earlier delivered slice — mobile-safe imported OGG audio bank (Round 39)

Godot 4.7.2 can SIGSEGV in the Android OpenSL/AudioTrack path while generated in-memory `AudioStreamWAV` cues play ([godotengine/godot#126555](https://github.com/godotengine/godot/issues/126555)). Round 38 found it on a clean AVD during onboarding and shipped a temporary mute guard. Round 39 replaced the guard:

- `godot/src/core/audio_bank.gd` (`ArtAudioBank`) routes Android to imported OGG assets and desktop/iOS to generated streams; it refuses WAV on the Android path. `ArtAudioPlatform` holds the policy.
- `godot/assets/audio/bank/` contains **138** committed OGG streams and `.ogg.import` files plus `manifest.json` (1.40 MiB of OGG; 18 legacy, 6 music bases, 12 stems, 8 ambience, 46 foley, 48 barks).
- `godot/tools/audio_bank_export.gd` dumps PCM; `scripts/build_audio_bank.py` encodes with PyAV/libvorbis and verifies frame counts + non-silence. TDD block 107 and `qa_metrics.audit_audio_streams()` check all 138 assets, OGG types, loop flags, synchronized stems, peak metadata, routing and desktop fallback.
- The temporary mute, Settings lockout and guard note were removed. Debug builds print `[ART audio] backend=imported_ogg imported_bank_assets=138`.
- The Round 39 APK (`559fe8c0…`) is superseded by the current Round 40 build above. Human listening and physical-device audio remain open.

## Earlier delivered slice — Android playable-build rescue and human validation kit (Round 38)

- Found the release-critical generated-WAV crash when onboarding first completed on a clean AVD; identified the matching Godot issue #126555.
- Shipped the temporary Android mute guard and current APK; Round 39 removed that guard and restored Android audio via the imported bank.
- Wrote `docs/release/HUMAN_VALIDATION_KIT.md` and `HUMAN_VALIDATION_RESULTS_TEMPLATE.md`: session plans, task IDs, severity rules, physical-device/controller/audio/blind-review matrix and Gate 15 exit criteria. **Sessions completed: 0. Gate 15 still FAIL.** The kit now includes task A5 for physical body-swipe list scrolling.

## Earlier delivered slice — Warung Bu Tini, seventh walkable area (Rounds 35–37)

Original ART customer-side errand; **not** a Warung Life Simulator clone and **not** shop management. See [PRODUCT_BOUNDARIES.md](PRODUCT_BOUNDARIES.md).

- Seventh walkable area; street portal + Neighborhood map; exit portal returns to street.
- Four packaged goods for immediate cash (teh kotak 8k, air jahe 9k, sabun mandi 14k, sampo 16k).
- One Nasi Bungkus per day on kasbon: Rp 12.000, +20 energy, +8 mood, no cash credited; real shared-debt entry with daily and rollback guards and the Rp 100.000 cap.
- Counter pays shared debt rows and offers the existing Rp 25.000 emergency loan.
- Bu Tini: 8 base lines, 2 seasonal lines, dynamic debt line; 164 ambient/chatter lines across four areas.
- Dedicated no-shadow warung lighting keeps the stage at 319 draw calls.
- TDD, four-viewport UI/contrast, ID/EN LQA, map, eight-stage performance, headless smoke and two captures.

Code: `godot/src/core/warung_bu_tini.gd`, `godot/src/scenes/warung_bu_tini_stage.gd`, `godot/src/ui/warung_bu_tini_board.gd`, main wiring, `warung_kasbon_day` save field, map node, TDD block 105, warung QA states. Evidence: `docs/release/images/warung-bu-tini.png`, `buku-warung.png`.

## Earlier slices in the tree

- Round 28: neighborhood emote reactions.
- Round 29: ambient neighborhood small talk.
- Round 30: Pasar Pagi market.
- Round 31: Balai Warga community hall.
- Round 32: seasonal ambient voicing.
- Round 33: Taman Bibit garden.
- Round 34: seasonal Ramadhan/Lebaran community events and hall dressing.

## Next recommended work

1. **Run human validation (Gate 15).** Use the [kit](release/HUMAN_VALIDATION_KIT.md): at least three first-time testers, a physical Android phone, physical controller, desktop/iOS/Android audio listening, physical-touch list scrolling (A5), the Kantor Agensi ART consultation, the Posyandu Melati growth record, the Surat Kampung reply step, screen-reader/narrator checks and blind visual review. Record every session with the template. Do not mark Gate 15 pass from emulator evidence.
2. **Physical Android validation.** Install the current APK on physical low/mid-range devices; listen to music/ambience/SFX/voice, toggle SFX/BGM, stress rapid cues and app lifecycle transitions; confirm body-swipe list scrolling and scrollbars with real touch; record device models. The emulator is not physical-device validation.
3. **Physical iOS validation.** When the iPhone is available, install and launch the current **r23** archive, confirm the accessibility/narration slice (Settings narrator, VoiceOver reading modal titles/dialogue), Posyandu Melati, the project-authored character motion, packaged notices, Text & UI Size setting, Surat Kampung/the office and the rest of the content are present, listen to audio and check touch/performance, then record the device/runtime evidence. r23 is built and codesign-verified but not installed; r15 on the device is stale. The iOS 27 simulator remains blocked by the template's x86_64-only slice.
4. **Release/compliance (Gate 13):** production signing, legal/contact fields, **publishing the reference `/delete-account` page at production HTTPS** with a real support contact, policy/store links and deletion SLA, store metadata, legal review of the asset inventory, production-signed mobile builds. The inventory is complete and fully cleared in [ASSET_PROVENANCE_LEDGER.md](release/ASSET_PROVENANCE_LEDGER.md); the font notices are packed and every character clip is project-authored. Current Android debug and iOS r23 development artifacts exist, but no production-signed build does.
5. **Production Web delivery:** deploy the refreshed `web-dist`, verify CDN/TLS/cache headers and compression, mobile-browser VRAM compatibility, service-worker update/offline behavior, and visual/human review. The local Web build is green but not hosted.
6. **Production live operations (Gate 12):** real ads/billing, production TLS/backends, distributed limits, anti-cheat, crash reporting, production device E2E.
7. **ART-original depth:** deepen homekeeper story, employer relationships and household systems. Warung Bu Tini scope is closed — no restocking, serving, shop profit or business-sim expansion.
8. **Content floors still open:** localization volume, world breadth beyond the current 9 areas, facial rig/blend shapes, human retention measurement. Re-check the practice overlay's scroll behavior on smaller screens; its drag boards were intentionally left interactive.
9. **Accessibility validation (Gate 8):** exercise the Round 52 screen-reader names/live regions, narrator and OS reduce-motion support with TalkBack, VoiceOver and a desktop screen reader; have humans listen to the narrator; verify the 130% large-text layout on physical devices; add colour-vision options and haptics. The current scale cap is 130% and these are not a complete accessibility solution.
10. **Character motion feel review:** the five replaced clips are project-authored procedural motion, not the old capture. Have human testers watch idle, walk, talk, jump and turn at gameplay speed and record whether the stride, arm swing and timing feel natural; adjust `godot/blender/rebuild_character_motion.py` and rebuild only if a concrete finding is recorded. `python3 scripts/asset_provenance.py --check --release` now passes for the character assets.
11. **Posyandu health-content review:** have Indonesian testers and, if available, a community-health reviewer read the five notes and the growth board; confirm the weight-change labels, rewards, tone and "not medical advice" framing are clear and culturally appropriate. The data are illustrative project-authored records, not real child data; do not add clinical diagnosis or treatment without qualified review.

## Reproduce the current checks

```bash
BIN=/tmp/art-quality-audit/godot/Godot.app/Contents/MacOS/Godot
cd /Users/mustafa/IdeaProjects/art-simulator

# TDD
"$BIN" --headless --path godot --script res://tests/run_tests.gd

# Python tests (23; includes deletion, provenance and gate checks)
python3 -m unittest discover -s tests -p 'test_*.py'

# Release asset provenance (823 files; --release fails on open blockers)
python3 scripts/asset_provenance.py --check
python3 scripts/asset_provenance.py --check --release

# Local reference live-ops service with the public deletion page
ART_SUPPORT_CONTACT=privacy@example.test python3 services/live_ops/server.py \
  --host 127.0.0.1 --port 8790 --db /tmp/art-quality-audit/r45-liveops.sqlite3
# Reference only (plain HTTP): http://127.0.0.1:8790/delete-account

# Strict gate
python3 scripts/qa_gate.py --godot-bin "$BIN" \
  --skip-live-web --skip-vision --perf-strict \
  --report /tmp/art-quality-audit/art-quality-gate.json

# Web refresh + local live-web QA (production-like gzip)
GODOT_BIN="$BIN" bash scripts/export_web.sh
python3 scripts/serve_web.py --port 8787 &
ART_CHROMIUM_BIN=/path/to/chromium python3 scripts/qa_live_web.py \
  --url http://127.0.0.1:8787 --json-out /tmp/art-quality-audit/live-web.json

# Web-enabled gate (12 suites, includes suite_7_live_web)
python3 scripts/qa_gate.py --godot-bin "$BIN" \
  --url http://127.0.0.1:8787 --skip-vision --perf-strict \
  --report /tmp/art-quality-audit/r52-web-gate.json

# Current iOS development archive (report this run's exact hash)
GODOT_BIN="$BIN" \
GODOT_HOME=/tmp/art-quality-audit/godot/r42-ios \
IOS_TEAM_ID=<team-id> \
IOS_OUTPUT_DIR=/tmp/art-quality-audit/godot/r52-ios \
IOS_ARCHIVE_NAME=ART-Simulator-r23.xcarchive \
bash scripts/export_ios.sh

# Captures
python3 scripts/quiet_render.py --timeout 420 --cwd "$PWD" -- \
  "$BIN" --rendering-driver opengl3 --audio-driver Dummy --path godot \
  --script res://tests/capture_qa_scenes.gd -- \
  --out /tmp/art-quality-audit/warung/captures-final

# Rebuild the mobile-safe OGG bank after audio content changes
python3 scripts/build_audio_bank.py --godot-bin "$BIN"
```

Use an isolated `HOME` and `TMPDIR`; on macOS confirm Low Power Mode is 0. For the local Web suite, set `HERMES_REAL_HOME` to the real user home when the QA process has an isolated HOME (Chrome needs it), and point `ART_CHROMIUM_BIN` at a Chromium/Chrome-for-Testing executable when `chromium` is not on PATH. The current Android test APK is at `build/art-simulator-debug.apk` (git-ignored; rebuild with `scripts/export_android.sh` using the cached 4.7.2 templates and a stable debug keystore). The refreshed Web export is tracked in `web-dist/` (Round 52: 74,913,668 bytes, 906 files); see [WEB_BUILD_EVIDENCE.md](release/WEB_BUILD_EVIDENCE.md). The current iOS archive is local/untracked at `/tmp/art-quality-audit/godot/r52-ios/ART-Simulator-r23.xcarchive`; `GODOT_HOME` in the iOS command is the cached home containing the 4.7.2 iOS template, while Xcode signing uses the real HOME. See [IOS_BUILD_EVIDENCE.md](release/IOS_BUILD_EVIDENCE.md). Do not reset the working tree; any uncommitted changes are in-progress work and must be preserved. The raw competitor benchmark extraction under `.rea-warung-life/` is intentionally local and git-ignored; only the written analysis is tracked.

## Handoff hygiene

Whenever work stops (even mid-round), update this file first with:

- what is verified and what is not;
- files changed;
- exact test/gate/capture results;
- known warnings or half-finished pieces;
- the next concrete action.

Then update README, release readiness, Android/iOS evidence, the refreshed audit and `METRICS.json` once the gate result is stable. Never mark the goal complete while Gates 13/15 and the required human evidence remain open.
