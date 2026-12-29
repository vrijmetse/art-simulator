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

- TDD: **2,817 passed, 0 failed**.
- Strict gate: **12/12 suites** (11 offline suites plus `suite_7_live_web`), Vitest 48, **Python 23**, live-ops 25, smoke pass.
- UI/layout: **1,123 controls**, 0 violations at the four standard viewports, plus **562 controls** in two 130% large-text passes with 0 violations; contrast **995** checks, worst **4.54**; ID/EN LQA pass.
- Performance: **nine stages**, **6.8 ms average / 10.1 ms p95** hidden-window in the final Web-enabled gate; worst 599 draw calls, 173,472 primitives, 148.8 MB texture VRAM.
- Android test APK: current **Round 48** debug build (29 December, 1.6.0/16, SHA-256 `8ca98f018dc542ea75d7f16c81e2e52a1512e6742a56d0cc9f5da095ebd9c3a1`, 134,469,957 bytes) was installed on cached emulator `art_r38` and launch-checked. It rebuilds the Round 46 code to package the Fraunces OFL and DejaVu notices inside the APK; startup logged the imported OGG bank, no fatal/script errors appeared, and the original save hash stayed `8326984b…`. The **Round 46** build remains the runtime evidence for Settings, the Settings body-swipe to **Text & UI Size**, the 100%→130% cycle and restart persistence; **Round 44** remains evidence for map/office/phone-swipe/Surat Kampung. Android loads the **imported OGG bank** (138 streams) through `ArtAudioBank`. Human listening and physical-device/touch validation remain open.
- iOS test archive: current **r20** built and codesign-verified 29 December with `scripts/export_ios.sh` (Release arm64, Personal Team `TKRZU4477P`, pack 76,866,756 bytes, SHA-256 `9eb9218be8c2ec1ebfbcecf1ff59d968f723e01096d61002166907446cdbac25`, TDD 2,817). It packages the Fraunces/DejaVu notices. It is **not installed or launched**: the physical iPhone was unavailable and the Godot 4.7.2 simulator template slice is x86_64-only. The device still has the stale r15 pack. See [iOS build evidence](docs/release/IOS_BUILD_EVIDENCE.md).
- Web bundle: tracked `web-dist/` refreshed 29 December (Godot 4.7.2, PCK **75,055,812** bytes, **898** files; gzip wire **54,677,954** bytes; desktop S3TC/BPTC VRAM set; Android OGG bank excluded; Fraunces/DejaVu notices included). The final Web-enabled gate passed. The Round 46 bundle run opened Settings, cycled **Text & UI Size** to 130% and confirmed persistence after reload with zero console errors; the Round 44 bundle run reached title → onboarding → home → phone grid → Surat Kampung (locked state), and the earlier bundle covered map → office. Round 48 rebuilds the same code with the Fraunces/DejaVu notices packed. It is **not production-deployed**; production cache/TLS and mobile-Web texture compatibility remain untested. See [Web build evidence](docs/release/WEB_BUILD_EVIDENCE.md).
- New walkable area: **Kantor Agensi ART** (eighth), reached from the street and map; daily career consultation (+4 XP/+3 mood), rotating bilingual tips, career/certification summaries, own save field and sanitizer, stage, board, smoke, capture and QA coverage. See [README](README.md).
- New narrative system: **Surat dari Kampung** (22nd phone app, 12 bilingual family letters with 24 reply choices, two-day unlock cadence after the remittance goal, unread badge and reply responses). Save fields `remittance_completed_day`, `letters_seen_count` and `letters_replied` are schema/sanitizer-covered. See [README](README.md).
- Public account-deletion route: the reference live-ops service now serves a self-contained bilingual **`GET /delete-account`** page (sign-in, optional JSON export, second password entry, irreversible-deletion confirmation, then `POST /v1/account/delete`), with configurable `ART_SUPPORT_CONTACT` and no-store/nosniff/CSP/frame-denial headers. It is covered by 2 new Python tests (the suite is now 23 after the Round 47 provenance checks) and a clean local Playwright flow through export and deletion to a post-delete login 401. It is **not published at production HTTPS**; production deployment, a real support contact, store-listing/privacy-policy links and a documented deletion SLA remain Gate 13 work. See [live-ops notes](services/live_ops/README.md) and [screenshots](docs/release/images/public-delete-step2.jpg).
- New accessibility feature: **Text & UI Size** in Settings cycles **100% / 115% / 130%**, persists in `ui_scale`, applies to the whole interface at boot and after reset, and is covered by TDD, a 130% large-text layout audit and the 49th capture. See [the large-text capture](docs/release/images/settings-large-text.png). Assistive-technology and human accessibility review are still missing.
- Release asset provenance: [ASSET_PROVENANCE_LEDGER.md](docs/release/ASSET_PROVENANCE_LEDGER.md) inventories **823** non-generated files under `godot/assets` with SHA-256 hashes in the JSON ledger. **808 are cleared; 15 character GLBs are unresolved** because their embedded Idle/Jump/Talk/Turn_L/Walk clips are third-party motion capture with no licence evidence from the upstream char-kit/npcforge project. One open blocker remains: the motion licence. Both Fraunces and DejaVu notices are now packed in the Web PCK and Android/iOS builds. This is a complete inventory, not legal clearance.
- Captures: **49/49** scenes; audio audit: 138 generated streams **plus 138 imported OGG assets**.
- Source: **86 production GDScripts / 33,206 lines**, `main_game.gd` 11,275 lines, 610 `_t()` call sites.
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

# Release asset provenance (823 files; --release fails on open blockers)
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
  --report /tmp/art-quality-audit/r48-web-gate.json

# Current iOS development archive (needs Xcode, an Apple team and the iOS template)
GODOT_BIN="$BIN" GODOT_HOME=/path/to/isolated-godot-home IOS_TEAM_ID=<team-id> \
  IOS_OUTPUT_DIR=/tmp/art-quality-audit/godot/r48-ios \
  IOS_ARCHIVE_NAME=ART-Simulator-r20.xcarchive bash scripts/export_ios.sh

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
- Gate 13: production signing, legal/contact fields, **publishing the reference public deletion page at production HTTPS**, store metadata, **resolving the character-motion licence**, and production-signed mobile builds. The asset inventory is complete in [ASSET_PROVENANCE_LEDGER.md](docs/release/ASSET_PROVENANCE_LEDGER.md); the font notices are packaged, but the motion rights remain unresolved.
- Android audio: the imported OGG bank and router remove the generated-WAV crash and the temporary mute; the current Round 48 launch logged the imported bank, and the Round 40 clean-AVD run reached the full path with a live audio track. Human listening and physical-device audio validation are still open. If audio content changes, rebuild the committed bank; never re-enable generated WAV on Android.
- Gate 12: real ads/billing, production TLS/backends, distributed limits, anti-cheat and crash reporting.
- Localizable volume remains far below the benchmark; world breadth is now 8 walkable areas plus 5 tier contexts vs 15 benchmark areas; facial rig/blend shapes absent; human retention unmeasured. The new family letters still need human editorial/tone/cultural review.
- Android touch scrolling: body-swipe list scrolling is fixed; Round 46 re-passed the Settings body swipe, the phone-grid swipe remains Round 44 evidence and Buku Warung remains Round 40 evidence. Round 48 is a licence-only rebuild of the same code. Physical-touch confirmation remains task A5 of the validation kit.
- Web: production deployment/CDN/TLS/caching, mobile-browser VRAM compatibility, visual-AI review and human Web playtest remain open. The local Web build is refreshed and local-live-web verified only.
- Current Android debug and iOS r20 development artifacts exist (29 December). The iOS r20 archive is built and codesign-verified but not installed; the installed r15 pack is stale. No current production-signed mobile build exists.

For the live status and next actions, always read [docs/WORK_HANDOFF.md](docs/WORK_HANDOFF.md) first.
