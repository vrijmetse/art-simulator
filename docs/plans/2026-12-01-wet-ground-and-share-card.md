# Round 20 — Wet-Ground Sheen & Puddles (Gap G6) and Share Card Exporter (Gap G9)

**Goal:** Close the final 2 gaps from the Warung Life Simulator teardown:
1. **Gap G6:** Dynamic wet-ground sheen & puddle reflections in street mode during and after rain (`_cur_weather == "hujan"`).
2. **Gap G9:** Share Card Generator for player achievements & weekly report cards in Phone OS and career modal.

---

## 1. Context & Baseline
- **Gap G6 (Wet-Ground Sheen):** Warung Life has wet reflections on the pavement after rainfall that heighten tactile ambiance. Currently, ART Simulator has falling rain particles and rain audio loops, but the ground retains dry roughness throughout rain.
- **Gap G9 (Share Card Generator):** Warung Life has viral shareable player stat cards. We provide an authentic "Kartu Warga Teladan RT 04" generator that composes a high-resolution report card and offers instant download/export.

---

## 2. Design Specification

### 2.1 Puddle & Wet-Ground Sheen (`godot/src/core/atmosphere.gd` & `main_game.gd`):
- Puddle instances:
  - Add `var _puddle_nodes: Array[MeshInstance3D] = []` and `var _wet_ground_timer: float = 0.0`.
  - In `_spawn_puddles()`: called in `_enter_street_mode()`. Creates 4 flat elliptical cylinder puddle meshes (`CylinderMesh`, `top_radius = 0.45..0.75, bottom_radius = 0.45..0.75, height = 0.005`) placed on street walkways at `y = 0.012`.
  - Material: `StandardMaterial3D` with `albedo_color = Color(0.12, 0.14, 0.15, 0.85)`, `roughness = 0.06` (mirror-smooth), `metallic = 0.40`.
  - Parenting: parented to `stage_root`.
  - Lifecycle: `_clear_puddles()` frees all instances and clears `_puddle_nodes`. Called in `_enter_home_mode()`, `_start_shift()`, and at the start of `_spawn_puddles()`.
- Wet ground dynamics:
  - If `_cur_weather == "hujan"`: `_wet_ground_timer = 30.0`.
  - In `_process(delta)`: `_wet_ground_timer = maxf(0.0, _wet_ground_timer - delta)`.
  - Puddles are visible when `_wet_ground_timer > 0.0` in street mode.

### 2.2 Share Card Generator (`godot/src/core/share_card.gd`):
- Pure `Image` procedural composition (512x640) with built-in 5x7 ASCII pixel font blitter (100% headless-safe, zero SubViewport dependency):
  - Card background: warm ivory-cream (`Color(0.98, 0.96, 0.92)`) with teak wood double border.
  - Header: `"KARTU WARGA TELADAN RT 04"` / `"RT 04 CITIZEN MERIT CARD"`
  - Framed player portrait (using `Portraits.get_player_portrait()`)
  - Player name & Career tier badge
  - Trust Stars: `[5/5 BINTANG]`
  - Stats box: Total Shifts, Total Rp, Days in Town
  - Official RT 04 seal stamp
- Provides:
  - `generate_card_image(save: Dictionary, locale: String) -> Image`
  - `export_png_buffer(save: Dictionary, locale: String) -> PackedByteArray`

### 2.3 UI Integration in `main_game.gd`:
- In Phone OS `reviews` and `leaderboard`, add a `"Bagi Kartu Rapor"` / `"Share Report Card"` button.
- Clicking opens `_open_share_card_modal()`:
  - Uses standard `_clear_modal()`, builds preview texture rect from `ShareCard.generate_card_image()`, and calls `_show_modal()`.
  - `"Unduh Kartu"` / `"Download Card"` button:
    - If `OS.has_feature("web")`: calls `JavaScriptBridge.download_buffer(png_bytes, "kartu_rapor_sari.png", "image/png")`.
    - Else: writes to `user://kartu_rapor_sari.png` and shows toast.
  - Safe for all test bots and fuzzers (dismissible via backdrop / `Escape`).

---

## 3. Invariants & Guard Rails

1. **Deterministic & Headless-Safe:**
   - Image generation uses pure Godot `Image` operations (`Image.create(512, 640, false, Image.FORMAT_RGBA8)`), fully executable in headless CLI tests without crashing.
2. **WebGL / Compatibility Renderer Safety:**
   - Puddle meshes are standard low-poly quad/cylinder meshes with standard `StandardMaterial3D`, zero custom heavy shaders that could drop framerate on mobile WebGL.
3. **Automated QA & Fuzzing Safety:**
   - Share modal closes cleanly with standard escape / backdrop / button handlers.
4. **Bilingual Parity:**
   - 100% ID and EN text for share card headings, stat labels, and modal buttons.

---

## 4. Implementation Steps

1. **`godot/src/core/share_card.gd`:**
   - Implement `generate_card_image(save: Dictionary, locale: String) -> Image`.
2. **`godot/src/scenes/main_game.gd`:**
   - Add puddle nodes `_puddle_nodes: Array[MeshInstance3D]` spawned in `_enter_street_mode()`.
   - Update visibility/sheen in `_refresh_atmosphere()`.
   - Add `"Bagi Kartu"` button in Phone OS `reviews` and `leaderboard` and implement `_open_share_card_modal()`.
3. **TDD Coverage (`godot/tests/run_tests.gd` Section 62):**
   - Test `ShareCard.generate_card_image()` dimensions, pixel content, and bilingual titles.
   - Test puddle spawn and wet reflection toggle.
4. **Verification:**
   - Stage 2 plan review, Stage 4 code review, 11-suite offline QA, Web/APK export, Coolify deploy, 12-suite live QA gate, visual verification via `vision_analyze`.
