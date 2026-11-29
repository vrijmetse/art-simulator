# Round 13 — Visual, HUD, Diorama & Variant A Modal Quality Overhaul

**Goal:** Elevate the actual visual, spatial, and UI/UX quality visible in live gameplay screenshots (`qa_vis_home_1280.png`, `qa_vis_shift_1280.png`, `qa_vis_street_1280.png`, `Wardrobe`, `Map`, `Story`, `Phone OS`) to consistent `>= 9.2/10` craft — zero visual bugs, zero raw bracket badges, crisp emerald chore targets, tighter character-forward diorama framing, soft atmospheric horizon blend, and unified Sunlit Cozy Passbook styling across every modal.

## Concrete Changes

### 1. Shift Chore Floor Rings & Natural Dialogue (`godot/src/scenes/chore_hotspot.gd`, `godot/src/core/wishlist_story.gd`)
- **`chore_hotspot.gd`:**
  - Raise hotspot root `position.y` from `0.03` → **`0.048`** so rings always sit cleanly above room rugs and tile bevels.
  - Replace the nearly invisible 22%-alpha pale-yellow disc (`Color(0.95, 0.84, 0.48, 0.22)`) with a bright emerald **hollow ring + inner target disc**:
    - Primary `_ring_mesh` uses a `TorusMesh` (`outer_radius = 0.38`, `inner_radius = 0.30`, `rings = 24`, `ring_segments = 12`) with crisp emerald albedo/emission (`Color(0.16, 0.84, 0.46, 0.72)` idle, `emission_energy_multiplier = 0.55`; when `near == true`, bright sunlit emerald-gold `Color(0.24, 0.96, 0.54, 0.95)`, `emission_energy_multiplier = 0.95`).
    - Child `_inner_disc` (`CylinderMesh` `top_radius = 0.28`, `height = 0.002`, `Color(0.16, 0.84, 0.46, 0.16)`) fades out smoothly in `mark_completed()`.
- **`wishlist_story.gd`:**
  - Add static `strip_honorific(raw_name: String) -> String` stripping leading `"Mbak "`, `"Mas "`, `"Kak "`, `"Ibu "`, `"Bu "`, `"Pak "` (case-insensitive) when followed by a first name, and use it in `get_opening_story()` (`"Nak %s..."`) so `"Mbak Sari"` renders as `"Nak Sari"` instead of `"Nak Mbak Sari"`.

### 2. HUD Hierarchy & Shift De-Cluttering (`godot/src/scenes/main_game.gd`)
- **Top-Left Rating Label (`_build_hud`):**
  - Add `"Rating"` micro-label (`11px`, `Color(0.361, 0.263, 0.188)`) at the start of `_stars_row` (`Rating ★ ★ ★ ★ ★`) so players immediately understand the 5-star row.
- **Shift Event Folded Into Checklist Card (`_build_hud`, `_refresh_hud`, `_start_shift`):**
  - Add `_lbl_shift_event: Label` inside `_tasks_card` right below `_btn_tasks_toggle` (warm amber badge color `Color(0.541, 0.322, 0.118)`, visible only when `_in_shift` and `_shift_event.get("id", "normal") != "normal"`).
  - Keep `_start_shift` toast concise without competing with the opening checklist card (`"Shift dimulai!"` when normal, or skipped if `_shift_event` is already displayed inside `_tasks_card`).

### 3. Tighter Cozy Diorama Camera & Horizon Fog (`godot/src/scenes/main_game.gd`, `godot/src/core/atmosphere.gd`)
- **Camera Framing (`main_game.gd:1590`):**
  - Indoor (`home` / `shift`): `Vector3(3.15, 3.10, 3.50)` → **`Vector3(2.62, 2.58, 2.94)`** (~17% closer so room & character silhouettes fill ~72% of the frame instead of ~45%).
  - Street (`street`): `Vector3(2.90, 2.95, 3.85)` → **`Vector3(2.65, 2.65, 3.45)`**.
  - Add static helper `ArtAtmosphere.get_camera_offset(world_mode: String) -> Vector3` so unit tests assert exact framing without duplicating literals.
- **Atmospheric Horizon Fog (`atmosphere.gd:152-180`):**
  - Enable gentle exponential fog on `Environment`:
    - `env.fog_enabled = true`
    - `env.fog_mode = Environment.FOG_MODE_EXPONENTIAL`
    - `env.fog_density = 0.012 if world_mode == "street" else 0.018`
    - `env.fog_light_color = sky_mat.sky_horizon_color` (warm morning cream, golden sunset, indigo night, misty rain)
  - Soften `ground_bottom_color` & `ground_horizon_color` so the exterior lawn melts smoothly into the horizon instead of a sharp green-to-blue edge.

### 4. Variant A (*Sunlit Cozy Passbook*) Modal & WCAG Contrast Polish (`godot/src/scenes/main_game.gd`)
- **Zero `[Terkunci]` / `[Lokasi Aktif]` raw brackets + WCAG `>= 4.5:1` contrast:**
  - Replace `[Terkunci]` / `[Locked]` / `[Lokasi Aktif]` in `_open_wardrobe_modal` (`3176`), `_open_storybook_modal` (`2762`), and `_open_map_modal` (`3597`) with clean natural labels (`🔒 %s · %d XP` or cozy badge cards using `_build_cozy_item_card` / clean `✓ Aktif` suffix) AND upgrade locked button text color across `2501`, `2764`, `3604` from `Color(0.541, 0.475, 0.408)` → **`Color(0.361, 0.263, 0.188)`** (`>= 5.8:1` contrast on cream `#ECE4D8`).
  - Upgrade Wardrobe modal (`_open_wardrobe_modal`) so each uniform card shows a clean status pill (`✓ Dipakai` / `Terbuka` / `Terkunci · 80 XP`) alongside `44px` color swatch buttons.
- **Phone OS App Grid (`_render_phone_app`):**
  - Wrap each app launcher button inside a tactile white rounded card (`PanelContainer` with `_make_box(Color(1.0, 1.0, 1.0), Color(0.898, 0.831, 0.745), 16, 10, 8)`) instead of flat unframed buttons floating on cream.

## TDD & Verification Plan
1. **Red TDD (`godot/tests/run_tests.gd` Section 55):**
   - Assert `WishlistStory.strip_honorific("Mbak Sari") == "Sari"`, `strip_honorific("Mas Budi") == "Budi"`, and `get_opening_story(..., "Mbak Sari")[0]["text"]` contains `"Nak Sari"` (never `"Nak Mbak"`).
   - Assert `ArtAtmosphere.get_camera_offset("home").length() < 4.9` (closer diorama framing) and `ArtAtmosphere.apply_lighting(...)` sets `env.fog_enabled == true` with `env.fog_density > 0.0`.
   - Assert `ArtChoreHotspot` builds a `TorusMesh` `_ring_mesh` at `position.y >= 0.045` with emerald green channel (`g > r` and `g > b`).
   - Assert `main_game.gd` contains zero `"[Terkunci]"` or `"[Locked]"` strings and zero `Color(0.541, 0.475, 0.408)` locked-button contrast violations.
2. **Visual Verification:**
   - Capture multi-scene OpenGL3 screenshots (`onboarding`, `home`, `shift`, `street`, plus `wardrobe` / `phone` / `career` modal check) and inspect directly with `vision_analyze`.
3. **Full 12-Suite Live QA Gate:**
   - Run Stage 4 Adversarial Diff Review (`delegate_task`) → commit & push `main` → Coolify deploy → `python3 scripts/qa_gate.py --url https://game.shr.co.id` (`12/12 PASS`).
