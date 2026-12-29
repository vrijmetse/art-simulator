# AGENTS.md — start here when resuming ART Simulator

## What this project is

**ART Simulator** is an Indonesian **Asisten Rumah Tangga** life-simulation game. The player builds a homekeeper career through shifts, chores, employer trust, budgeting, remittance, household stories and neighborhood life. The canonical implementation is **Godot 4.7.2** in `godot/`. One implementation only.

**Warung Life Simulator 2.0 is the benchmark floor, not the product to copy.** All art, story, cast, audio, code and data must remain original ART work. The in-world **Warung Bu Tini** is an original ART errand stop, not a shop-management mode. Read [docs/PRODUCT_BOUNDARIES.md](docs/PRODUCT_BOUNDARIES.md) before proposing scope.

## Non-negotiables

- Preserve the ART homekeeper story, Indonesian setting, original art and one Godot implementation.
- Landscape **1280×720** is primary; portrait is a responsive fallback.
- Do not copy Warung Life Simulator assets, code, story, data, names or UI. Benchmark only.
- Do not turn Warung Bu Tini into restocking, serving, shop-profit or shop-upgrade gameplay.
- Preserve every existing test; never reduce a guard to make a feature pass.
- Verify with TDD, the strict QA gate, captures and, where relevant, a rendered probe.
- Never claim the objective complete without **human playtest, physical-controller, human audio, physical Android device and blind visual review** evidence.

## First reads

1. [docs/WORK_HANDOFF.md](docs/WORK_HANDOFF.md) — latest verified state, exact files and next actions.
2. [README.md](README.md) — product summary, current numbers, evidence links.
3. [docs/PRODUCT_BOUNDARIES.md](docs/PRODUCT_BOUNDARIES.md) — benchmark / clone boundary.
4. [docs/release/RELEASE_READINESS.md](docs/release/RELEASE_READINESS.md) — release and production gaps.
5. [docs/audits/2026-12-28-flagship-parity-refresh/REPORT.md](docs/audits/2026-12-28-flagship-parity-refresh/REPORT.md) and [METRICS.json](docs/audits/2026-12-28-flagship-parity-refresh/METRICS.json) — 15-gate scorecard and machine-readable values.
6. [CREDITS.md](CREDITS.md) — asset provenance the project can currently evidence.

## Current verified snapshot — 29 December 2026

- TDD: **2,890 passed, 0 failed**.
- Strict gate: **12/12 suites** (11 offline suites plus `suite_7_live_web`), Vitest 48, **Python 23**, live-ops 25, smoke pass.
- UI/layout: **1,151 controls**, 0 violations at the four standard viewports, plus **576 controls** in two 130% large-text passes with 0 violations; contrast **1,013** checks, worst **4.54**; ID/EN LQA pass.
- Performance: **ten stages**, **5.6 ms average / 10.7 ms p95** hidden-window in the final Web-enabled gate; worst 600 draw calls, 174,968 primitives, 149.4 MB texture VRAM.
- Android test APK: current **Round 52** debug build (29 December, 1.6.0/16, SHA-256 `a310cdece0e4fc25d5c54436ea54cb44ee7c41ce13aef3a87093ae58c2c267a2`, 134,327,243 bytes) was installed on cached emulator `art_r38`, launched with the imported OGG bank and no fatal/script errors, and opened Settings. The new **Bacakan UI** control showed as enabled with Google TTS, toggled to **Aktif**, and the saved `"read_aloud": true` survived a force-stop; the original save was restored byte-for-byte (SHA-256 `8326984b…`). Round 50 remains the device evidence for the nine-place map, Posyandu Melati and the perfect growth record (**+4 XP / +3 mood**, records 3); Round 46 remains evidence for Text & UI Size and restart persistence; Round 44 for map/office/phone-swipe/Surat Kampung. It keeps Posyandu Melati, project-authored character motion in all 15 GLBs and the packaged Fraunces OFL and DejaVu notices. Android loads the **imported OGG bank** (138 streams) through `ArtAudioBank`. Human listening and physical-device/touch validation remain open.
- iOS test archive: current **r23** built and codesign-verified 29 December with `scripts/export_ios.sh` (Release arm64, Personal Team `TKRZU4477P`, pack 76,724,596 bytes, SHA-256 `445a5f1bab36591009804bd9d6d4599e2a07f0fdb1f8bff8ee2d1b04ef289668`, TDD 2,890). It includes the accessibility/narration slice, Posyandu Melati, the project-authored character motion and the packaged Fraunces/DejaVu notices. It is **not installed or launched**: the physical iPhone was unavailable and the Godot 4.7.2 simulator template slice is x86_64-only. The device still has the stale r15 pack. See [iOS build evidence](docs/release/IOS_BUILD_EVIDENCE.md).
- Web bundle: tracked `web-dist/` refreshed 29 December (Godot 4.7.2, PCK **74,913,668** bytes, **906** files; gzip wire **54,531,687** bytes; desktop S3TC/BPTC VRAM set; Android OGG bank excluded; Posyandu Melati, accessibility/narration, project-authored character motion and Fraunces/DejaVu notices included). The final Web-enabled gate passed **12/12**; TDD **2,890**; UI **1,151 + 576 large-text controls**; contrast **1,013 / worst 4.54**; performance **5.6 ms avg / 10.7 ms p95**, 600 draw calls, 174,968 primitives. The Round 46 bundle run opened Settings, cycled **Text & UI Size** to 130% and confirmed persistence after reload with zero console errors; the Round 44 bundle run reached title → onboarding → home → phone grid → Surat Kampung (locked state), and the earlier bundle covered map → office. Round 52 rebuilds the bundle with the accessibility slice. It is **not production-deployed**; production cache/TLS and mobile-Web texture compatibility remain untested. See [Web build evidence](docs/release/WEB_BUILD_EVIDENCE.md).
- New walkable area — **Posyandu Melati** (ninth, Round 50): reached from the street and map, with its own stage, growth board, ten-day/30-child record rotation, five bilingual health notes, daily reward and save fields `posyandu_day`/`posyandu_records`, four-viewport UI/contrast/LQA coverage, ten-stage performance coverage, captures and Android runtime path. See [README](README.md).
- Walkable area — **Kantor Agensi ART** (eighth): reached from the street and map; daily career consultation (+4 XP/+3 mood), rotating bilingual tips, career/certification summaries, own save field and sanitizer, stage, board, smoke, capture and QA coverage. See [README](README.md).
- New narrative system: **Surat dari Kampung** (22nd phone app, 12 bilingual family letters with 24 reply choices, two-day unlock cadence after the remittance goal, unread badge and reply responses). Save fields `remittance_completed_day`, `letters_seen_count` and `letters_replied` are schema/sanitizer-covered. See [README](README.md).
- Public account-deletion route: the reference live-ops service now serves a self-contained bilingual **`GET /delete-account`** page (sign-in, optional JSON export, second password entry, irreversible-deletion confirmation, then `POST /v1/account/delete`), with configurable `ART_SUPPORT_CONTACT` and no-store/nosniff/CSP/frame-denial headers. It is covered by 2 new Python tests (the suite is now 23 after the Round 47 provenance checks) and a clean local Playwright flow through export and deletion to a post-delete login 401. It is **not published at production HTTPS**; production deployment, a real support contact, store-listing/privacy-policy links and a documented deletion SLA remain Gate 13 work. See [live-ops notes](services/live_ops/README.md) and [screenshots](docs/release/images/public-delete-step2.jpg).
- Accessibility feature — **Text & UI Size** in Settings cycles **100% / 115% / 130%**, persists in `ui_scale`, applies to the whole interface at boot and after reset, and is covered by TDD, a 130% large-text layout audit and the capture sequence. See [the large-text capture](docs/release/images/settings-large-text.png).
- Accessibility feature — **Round 52 narrator and screen-reader semantics**: modal titles, toasts and dialogue are polite live regions; the modal close button and dialogue control have localized accessible names; HUD energy/mood bars are named; the opt-in `read_aloud` narrator speaks modal titles, dialogue, notifications and the focused control with the system TTS voice; and OS reduce-motion is honoured. A windowed macOS probe found 180 voices including Indonesian; Android showed the control enabled with Google TTS and persisted `read_aloud=true`. Human screen-reader/narration/listening validation, colour-vision modes and haptics are still open. See [Settings](docs/release/images/settings-large-text.png) and [Android Settings](docs/release/images/android-accessibility-r52.jpg).
- Release asset provenance: [ASSET_PROVENANCE_LEDGER.md](docs/release/ASSET_PROVENANCE_LEDGER.md) inventories **823** non-generated files under `godot/assets` with SHA-256 hashes in the JSON ledger. **All 823 are cleared, with zero unresolved entries and no open provenance blockers.** All seven clips in the 15 character GLBs are project-authored: `Clean`/`Celebrate` from `build_characters.py`, and `Idle`/`Jump`/`Talk`/`Turn_L`/`Walk` from `rebuild_character_motion.py`, which replaced the upstream third-party capture in Round 49. Both Fraunces and DejaVu notices are packed in the Web PCK and Android/iOS builds. `--check --release` now passes. This is an evidence inventory, not legal clearance.
- Captures: **51/51** unique scenes; audio audit: 138 generated streams **plus 138 imported OGG assets**. Verify uniqueness after any capture rerun; a hidden-window run can occasionally return the first frame for every scene.
- Source: **90 production GDScripts / 34,191 lines**, `main_game.gd` 11,459 lines, 628 `_t()` call sites.
- Captured evidence and detailed feature list: [README.md](README.md).
- Parity scorecard: **6 PASS / 7 PARTIAL / 2 FAIL**; Gates 13 and 15 remain FAIL. The objective is **not** complete.

Always treat the latest gate output as authoritative if these numbers differ; update docs and `METRICS.json` in the same slice.

## Validation commands

Reference environment:

```bash
BIN=/tmp/art-quality-audit/godot/Godot.app/Contents/MacOS/Godot
```

If that path is absent, locate the Godot 4.7.2 binary and pass it to `--godot-bin`. See `docs/WORK_HANDOFF.md` for the isolated-home pattern.

```bash
# Headless TDD
cd /Users/mustafa/IdeaProjects/art-simulator
"$BIN" --headless --path godot --script res://tests/run_tests.gd

# Python tests (23; includes deletion, provenance and gate checks)
python3 -m unittest discover -s tests -p 'test_*.py'

# Local reference live-ops service with the public deletion page
ART_SUPPORT_CONTACT=privacy@example.test python3 services/live_ops/server.py \
  --host 127.0.0.1 --port 8790 --db /tmp/art-quality-audit/liveops.sqlite3
# Reference only (plain HTTP): http://127.0.0.1:8790/delete-account

# Strict gate (on macOS ensure Low Power Mode is off)
python3 scripts/qa_gate.py \
  --godot-bin "$BIN" --skip-live-web --skip-vision --perf-strict \
  --report /tmp/art-quality-audit/art-quality-gate.json

# Release asset provenance (823 files, all cleared; --release now passes)
python3 scripts/asset_provenance.py --check
python3 scripts/asset_provenance.py --check --release

# Local Web refresh + live-web QA (server gzips PCK/WASM)
GODOT_BIN="$BIN" bash scripts/export_web.sh
python3 scripts/serve_web.py --port 8787 &
ART_CHROMIUM_BIN=/path/to/chromium python3 scripts/qa_live_web.py \
  --url http://127.0.0.1:8787 --json-out /tmp/art-quality-audit/live-web.json
# Or include suite_7_live_web in the gate. If using an isolated HOME on macOS,
# set HERMES_REAL_HOME to the real user home so Chrome can initialise.
python3 scripts/qa_gate.py \
  --godot-bin "$BIN" --url http://127.0.0.1:8787 --skip-vision --perf-strict \
  --report /tmp/art-quality-audit/r52-web-gate.json

# Current iOS development archive (needs Xcode, an Apple team and the iOS template)
GODOT_BIN="$BIN" GODOT_HOME=/path/to/isolated-godot-home IOS_TEAM_ID=<team-id> \
  IOS_OUTPUT_DIR=/tmp/art-quality-audit/godot/r52-ios \
  IOS_ARCHIVE_NAME=ART-Simulator-r23.xcarchive bash scripts/export_ios.sh

# Deterministic captures
python3 scripts/quiet_render.py --timeout 420 --cwd "$PWD" -- \
  "$BIN" --rendering-driver opengl3 --audio-driver Dummy --path godot \
  --script res://tests/capture_qa_scenes.gd -- \
  --out /tmp/art-quality-audit/warung/captures-final

# Rebuild the mobile-safe OGG bank only when AudioSynth/catalog content changes
python3 scripts/build_audio_bank.py --godot-bin "$BIN"
```

- Run renderer-dependent checks through `scripts/quiet_render.py`; never leave Godot windows on the desktop.
- Use isolated `HOME` and `TMPDIR` for runs.
- If a smoke assertion fails, fix it before rerunning the gate; Godot can hang until the gate timeout.

## Working conventions

- New save fields belong in `Progression.create_player_save`, `SaveStore.sanitize`, and TDD round-trip/tamper tests.
- Posyandu Melati uses illustrative, project-authored child weight records and general health notes. Do not present them as medical advice or replace them with real child data; keep same-day recording, reward and save-sanitizer guards in TDD.
- Accessibility: keep screen-reader names/live regions, the localised self-voicing narrator and OS reduce-motion support. The narrator is opt-in, must not speak during captures or smoke runs, and must say when no system voice is available. Verify any accessibility change on a real screen reader/native TTS before promising it; colour-vision modes and haptics remain open.
- Character motion is project-authored. `Clean` and `Celebrate` come from `godot/blender/build_characters.py`; `Idle`, `Jump`, `Talk`, `Turn_L` and `Walk` are generated by `godot/blender/rebuild_character_motion.py`. Run that generator after any character rebuild, regenerate the provenance ledger with `python3 scripts/asset_provenance.py --write`, and keep the all-seven-clip guard in `tests/test_asset_provenance.py`. Do not reintroduce the upstream char-kit motion clips.
- New UI boards must be responsive and added to the four-viewport UI, contrast and ID/EN LQA sweeps.
- New walkable areas need map and/or portal access, mode lighting/music/HUD/small-talk handling, performance coverage, smoke coverage and deterministic captures.
- New scrollable content must keep the 30 px touch deadzone and the drag pass-through (`_enable_drag_scroll_content`). PanelContainer cards default to `MOUSE_FILTER_STOP` and will block body swipes; preserve `LineEdit`/`TextEdit`/`Range` and drag-board interactivity.
- The Web preset uses desktop S3TC/BPTC VRAM formats (`for_desktop=true`, `for_mobile=false`) and excludes `assets/audio/bank/*`; this keeps the raw PCK under the **95 MB guard**. Do not add the mobile ETC2/ASTC set without rechecking that budget. Web audio uses the generated-PCM path.
- Add a numbered TDD block near the bottom of `godot/tests/run_tests.gd` and preserve all previous blocks.
- Avoid exposing godot Variant inference errors: annotate types where needed.
- Read files with the project `read` tool; prefer targeted patches. Do not reset unrelated uncommitted work.
- After each verified slice, update README, release readiness, iOS evidence, refreshed audit report, `METRICS.json`, and `docs/WORK_HANDOFF.md`.
- If work stops mid-round, leave `docs/WORK_HANDOFF.md` current within minutes, including exact files and commands.
- The in-world Warung Bu Tini scope is **closed**: customer-side household goods, daily rice-pack kasbon and shared-debt settlement. Do not expand it into shop management without a new product decision.

## Current open gaps

- Gate 15: no human playtest, physical controller, human listening, physical Android matrix or blind visual review. The [human validation kit](docs/release/HUMAN_VALIDATION_KIT.md) and [results template](docs/release/HUMAN_VALIDATION_RESULTS_TEMPLATE.md) are ready but no sessions have been run.
- Gate 13: production signing, legal/contact fields, **publishing the reference public deletion page at production HTTPS**, store metadata, legal review of the asset inventory, and production-signed mobile builds. The asset inventory is complete and fully cleared in [ASSET_PROVENANCE_LEDGER.md](docs/release/ASSET_PROVENANCE_LEDGER.md); the font notices are packaged and every character clip is project-authored.
- Android audio: the imported OGG bank and router remove the generated-WAV crash and the temporary mute; the current Round 52 launch logged the imported bank, and the Round 40 clean-AVD run reached the full path with a live audio track. Human listening and physical-device audio validation are still open. If audio content changes, rebuild the committed bank; never re-enable generated WAV on Android.
- Gate 12: real ads/billing, production TLS/backends, distributed limits, anti-cheat and crash reporting.
- Localizable volume remains far below the benchmark; world breadth is now 9 walkable areas plus 5 tier contexts vs 15 benchmark areas; facial rig/blend shapes absent; human retention unmeasured. The new family letters still need human editorial/tone/cultural review, Posyandu Melati’s health notes and child weight records still need human/cultural/health-copy review after the character-motion feel review, and the narrator/screen-reader/live-region implementation needs human assistive-technology validation.
- Android touch scrolling: body-swipe list scrolling is fixed; Round 46 re-passed the Settings body swipe, the phone-grid swipe remains Round 44 evidence and Buku Warung remains Round 40 evidence. Round 49 was a character-motion rebuild; Round 48 was a licence-notice rebuild of the same UI code; Round 50 adds Posyandu Melati and its tested board. Physical-touch confirmation remains task A5 of the validation kit.
- Web: production deployment/CDN/TLS/caching, mobile-browser VRAM compatibility, visual-AI review and human Web playtest remain open. The Web export includes the narrator UI and accessibility metadata; browser screen-reader/TTS availability is not validated. The local Web build is refreshed and local-live-web verified only.
- Current Android debug and iOS r23 development artifacts exist (29 December). The iOS r23 archive is built and codesign-verified but not installed; the installed r15 pack is stale. No current production-signed mobile build exists.

For the live status and next actions, always read [docs/WORK_HANDOFF.md](docs/WORK_HANDOFF.md) first.
