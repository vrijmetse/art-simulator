# Plan: All-8 Automated Game QA Gate (`qa_gate`) for ART Simulator

## Goal
Build a comprehensive, zero-shortcut, repeatable **8-Suite Automated Game QA Gate** covering every engineering, visual, UX, localization, economy, performance, asset-budget, fuzz, and live-PWA metric before any build ships to `https://game.shr.co.id`.

## Architecture & File Ownership
1. `scripts/qa_assets_audit.py` — **Suite 2 (Asset, Mesh, Texture & Bundle Budget Audit)**
2. `godot/tests/qa_metrics.gd` — **Suites 1, 3, 4, 5, 6, 8** (Performance/Frame-Pacing, 4-Viewport UI Layout & Touch-Target Matrix, WCAG Contrast Audit, LQA ID/EN Integrity, 100-Run Economy Monte Carlo Simulation, and 300-Action Monkey Fuzz Soak)
3. `scripts/qa_live_web.py` — **Suite 7 (Live Web, Headers, PWA & Headless Chromium Telemetry)**
4. `scripts/qa_gate.py` — **Unified CLI Runner & Scorecard Aggregator** (runs `run_tests.gd`, `--smoke-test`, `npm test`, `qa_assets_audit.py`, `qa_metrics.gd`, and `qa_live_web.py`, emitting structured JSON + readable PASS/FAIL scorecard)
5. `godot/tests/run_tests.gd` (Section 53) + `tests/core/qaGate.test.ts` — **TDD tests** validating thresholds, failure detection (negative cases), and cross-module invariants.

## Detailed Specifications

### Suite 1 — Performance, Frame-Pacing & Render Telemetry (`qa_metrics.gd`)
- Run under `xvfb-run -a -s "-screen 0 1280x720x24" godot4 --rendering-driver opengl3` (plus headless fallback guard).
- Instantiate `main_game.tscn`, enter **Home** (`Kos`), **Street**, and **Employer House (`ibu_melati`)**, advancing `45` frames per scene (`135` rendered frames total) while sampling:
  - `RenderingServer.viewport_get_render_info(vp_rid, RenderingServer.VIEWPORT_RENDER_INFO_TYPE_VISIBLE, RenderingServer.VIEWPORT_RENDER_INFO_DRAW_CALLS_IN_FRAME)` -> assert `<= 650`
  - `VIEWPORT_RENDER_INFO_PRIMITIVES_IN_FRAME` -> assert `<= 250000`
  - `RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TEXTURE_MEM_USED)` -> record MB (`<= 320 MB`)
  - Frame delta percentiles (`avg_ms`, `p95_ms`, `p99_ms`) -> assert `avg_ms <= 85.0` under Mesa software `llvmpipe` (or `<= 16.7` hardware).

### Suite 2 — Asset, Mesh, Texture & Bundle Budget Audit (`scripts/qa_assets_audit.py`)
- Pure-Python `.glb` binary parser (reads `glTF` JSON chunk: vertex accessors, primitive index counts, meshes, materials, embedded images):
  - `char_art*.glb` <= `45,000` tris (`>= 4,000` tris so no broken decimation)
  - NPCs (`char_*.glb`) <= `35,000` tris
  - Room/street stages (`room_*.glb`, `kampung_*.glb`, `cluster_*.glb`, `kamar_*.glb`) <= `140,000` tris
  - Zero embedded images with width/height `> 2048`
- Lightmaps (`godot/assets/lightmaps/*.png.import`): assert **all** have `compress/mode=2` and `compress/high_quality=true`.
- Export preset audit (`godot/export_presets.cfg`): assert `assets/portraits/_raw/*`, `assets/textures/*`, `blender/*`, `tests/*` are in `exclude_filter` on both Web and Android presets.
- Bundle size audit: if `web-dist/index.pck` exists, assert `<= 99,614,720` bytes (`95 MB`), and inspect `.pck` header table (or `godot --doctool`/directory check) to confirm zero `_raw` paths leaked.
- Supports `--json <path>` and unit-testable `audit_project(root_dir)` Python function.

### Suite 3 — UI Layout, Touch Targets & 4-Viewport Responsiveness (`qa_metrics.gd`)
- Viewports tested on live `main_game` HUD/overlays using `root.size`:
  - Desktop `1280×720`, Phone Portrait `390×844`, Phone Landscape `844×390`, Tablet `1024×768`
- Screens swept across each viewport:
  - `title`, `onboarding`, `home_hud`, `guide_1`, `guide_2`, `career`, `kos`, `wardrobe`, `map`, `settings`, `save_slots`, `log`, `cultural_notes`, `storybook`, `retention`, `phone_home`, `phone_bank`, `phone_shop`, `phone_chat`, `phone_debt`, `phone_log`
- Per screen × viewport assertions (collect all violations, fail if `> 0`):
  - Every visible `Button` with `!disabled` or visible interactive trigger has `size.y >= 44.0` and `size.x >= 44.0` (excluding intentional tiny decorative labels with `mouse_filter == MOUSE_FILTER_IGNORE` or `flat == true` only if wrapped inside a `>= 44px` parent touch control; explicitly inspect `size`!).
  - Every visible `Control` inside active modal/onboarding/HUD stays within viewport bounds (`rect.position.x >= -2`, `rect.position.y >= -2`, `rect.end.x <= vp.x + 2`, `rect.end.y <= vp.y + 2`) unless clipped inside a valid `ScrollContainer` ancestor!
  - Zero sibling interactive `Button` rect overlaps (`rect_a.intersects(rect_b.grow(-2.0))`).

### Suite 4 — Readability & WCAG 2.1 Contrast Audit (`qa_metrics.gd`)
- Walk visible `Label`, `RichTextLabel`, and `Button` controls across `onboarding`, `home_hud`, `guide_1`, `phone_home`, `phone_bank`, `career`, `settings`:
  - Resolve effective foreground `font_color` and nearest opaque/translucent `StyleBoxFlat` background (`normal` on Button, parent `PanelContainer` `panel` on Label).
  - Compute WCAG relative luminance `L = 0.2126*R_lin + 0.7152*G_lin + 0.0722*B_lin` and ratio `(L1 + 0.05) / (L2 + 0.05)`.
  - Assert contrast `>= 3.0` for UI buttons/chips/large text (`>= 14px`) and `>= 4.5` for standard body copy (`< 14px`), logging worst-3 pairs for visibility.

### Suite 5 — Localization & Copy Integrity (`qa_metrics.gd`)
- Sweep **every screen** from Suite 3 twice: `locale = "id"` and `locale = "en"`.
- Collect all visible `Label.text` + `Button.text` strings:
  - Fail if any non-balance price/fee/bonus string contains `"Rp 0"` (must be `"Gratis"` / `"Free"` — allow `"Terkirim Rp 0"` / `"Sent Rp 0"` / wallet `"Rp 0"` when explicitly prefixed as balance/remitted).
  - Fail on raw placeholder keys (`"TODO"`, `"FIXME"`, `"undefined"`, `"<null>"`).
  - Fail on obvious language-bleed tokens on the wrong locale (e.g., `"Start Working"`, `"Create ART"`, `"Indonesian Cultural Notes"`, `"Next (2/2)"` appearing in `locale="id"`, or `"Buat Karakter"`, `"Catatan Budaya"`, `"Mulai Kerja"`, `"Kamar Kos"` appearing in `locale="en"` — while whitelisting culturally authentic ID terms allowed in EN like `"Kos"`, `"Majikan"`, `"Daster"`, `"Batik"`, `"Angkot"`, `"Ojek"`, `"Bank Desaku"`).

### Suite 6 — Gameplay Economy & Progression Monte Carlo (`qa_metrics.gd`)
- Run **100 simulated 10-day trajectories** across 4 strategies (`25` each):
  1. `active_worker`: completes 2 shifts/day, eats/rests cleanly, sends surplus to village.
  2. `frugal_saver`: works shifts, buys zero non-essential decor, focuses remittance goal.
  3. `kasbon_abuser`: tests borrowing + immediate repay loop to verify `0` XP/money farming exploit.
  4. `rest_slacker`: rests repeatedly without working shifts -> must NOT profit (`ending_net_worth < starting_balance` or `remitted == 0`).
- Assert:
  - `100%` of `active_worker` & `frugal_saver` runs clear Day-10 remittance target (`Rp 150.000`) by Day 10 (`p50 <= Day 7`).
  - `kasbon_abuser` gains `0` exploitable XP from borrow/repay cycling.
  - `rest_slacker` ends with `<= 0` net profit and cannot unlock career tiers.

### Suite 7 — Live Web, Headers & Headless Chromium Reliability (`scripts/qa_live_web.py`)
- HTTP/Header audit on target URL (default `https://game.shr.co.id`, supports `--url`):
  - `GET /` -> HTTP `200`, `Cache-Control` includes `no-store` / `no-cache`
  - `HEAD /index.pck` -> HTTP `200`, size `<= 99,614,720` B
  - `GET /index.service.worker.js` -> HTTP `200`, contains `skipWaiting()` and `clients.claim()`
- Headless Chromium CDP check (`chromium --headless --remote-debugging-port=...` or `--dump-dom` + JS telemetry via raw WebSocket/subprocess, zero external `playwright` dependency needed!):
  - Captures `console.error`, `pageerror`, failed network requests (`status >= 400`), cold load time, and `<canvas>` dimensions after WASM init.

### Suite 8 — Monkey Input Fuzz / Soak Test (`qa_metrics.gd`)
- Deterministic seeded PRNG (`seed = 20261129`) performs **300 rapid randomized actions** on live `main_game`:
  - Open random modals, switch Phone tabs, toggle `id ↔ en`, cycle onboarding skin/outfit colors, trigger `Esc`/close, advance time ticks, toggle photo mode, open settings/slots.
- Assert after every step & at end:
  - Zero uncaught script nulls (`player != null`, `cam != null`, `hud != null`).
  - `save.money_rp >= 0`, `0 <= energy <= 100`, `0 <= mood <= 100`.
  - Closing all modals restores clean playable HUD (`!_modal_backdrop.visible`, `!_phone_wrap.visible`).

### Stage 2 Review Resolutions Applied
- **Suite 3 (`root.size` & `ScrollContainer`):** Call both `DisplayServer.window_set_size(sz)` and `root.size = sz` + `game._on_viewport_size_changed()` and wait 2 `process_frame`s after every resize/modal open; filter nodes via `is_visible_in_tree()` and exempt clipped children inside `ScrollContainer` when the `ScrollContainer` itself is inside bounds.
- **Suite 4 (Theme inheritance & alpha compositing):** Read colors via `get_theme_color("font_color")` / `get_theme_color("font_disabled_color")` / `get_theme_color("default_color")`; composite translucent `StyleBoxFlat.bg_color` (`a < 1.0`) against both dark (`#1f3a2e`) and light (`#e8e0d5`) worst-case backdrops.
- **Suite 5 (`"Rp 0"` & whitelist):** Reject `"Rp 0"` only in price/cost/fee/bonus context; whitelist `ART, Rp, XP, LV, HP, Kos, Majikan, Daster, Batik, Angkot, Ojek, Bank Desaku` in EN mode.
- **Suite 6 (Exact core APIs):** Drive simulation through `Progression.settle_shift`, `Progression.record_kasbon`, `Progression.pay_kasbon`, `Progression.should_collect_weekly_rent`, `Progression.pay_weekly_rent`, `MajikanCall.create_state`, and `WishlistStory.send_remittance`.
- **Suite 7 (Snap Chromium & stdlib WS):** Store Chromium profile in a non-hidden `$HOME/qa_chromium_profile` dir (cleaned via Python `shutil.rmtree`); implement RFC 6455 stdlib WebSocket CDP client and poll up to 45s for `<canvas>`.
- **Suite 2 (Non-indexed GLB & `.pck` header):** Handle missing `indices` (fall back to `POSITION` count), `mode == 5` (`TRIANGLE_STRIP`), and direct `GDPC` `.pck` table parsing.

### Verification & TDD Plan
- **Red:** Write Section 53 in `godot/tests/run_tests.gd` + Python unittest (`tests/qa_audit.test.py` or `tests/core/qaGate.test.ts`) verifying that `qa_assets_audit.py` and `qa_metrics.gd` exist, run, and **catch intentional synthetic violations** (e.g., uncompressed `mode=0` lightmap detection, contrast ratio `< 3.0` detection, `< 44px` button detection).
- **Green:** Implement `scripts/qa_assets_audit.py`, `godot/tests/qa_metrics.gd`, `scripts/qa_live_web.py`, `scripts/qa_gate.py`.
- **Verify:** Run the complete `python3 scripts/qa_gate.py` end-to-end and inspect every metric + scorecard output!
