# Round 11 — No Stones Unturned: Dock HP Integration, 44px Touch Targets, Screen Polish & Lightmap VRAM Compression

**Date:** 2026-11-28
**Goal:** Resolve every remaining UX, touch-target, autowrap, visual inconsistency, and asset compression issue surfaced by our 19-screen visual sweep and dual adversarial audits.

## Changes

### 1. Move `HP` Into Bottom-Right Action Dock (`main_game.gd`)
- Place `d_ph["wrap"]` inside `dock` (`dock_scrim`) alongside Action, Shift, Career, Outfits, and Upgrade (`6` icons total).
- Compact `dock` button width cleanly (`ic_box = 50×44`, `lbl = 54px`, `dock separation = 4`, `dock_scrim pad_h = 8`) so all `6` icons fit comfortably inside `360px` (`>= 230px` clear of `_joy_base` on `720px`-scaled portrait).
- Remove `_hp_bottom_left` container and update `_set_hud_focus_enabled()`, `_refresh_hud()`, and `_courier_toast` (`offset_bottom = -16 - pad_b` when `not show_joy`, `-120 - pad_b` when `show_joy`).

### 2. Touch Target Compliance (`>= 44px` on 100% of Buttons)
- Bump all `9` sub-`44px` buttons in `main_game.gd` (`_add_segmented_tabs`, `_open_career_modal`, `_open_wishlist_modal`, `_open_kos_modal`) from `36–38px` up to `44px` height.

### 3. Autowrap, Phone Log Consistency & Visual Polish
- Add `autowrap_mode = TextServer.AUTOWRAP_WORD_SMART` to `_open_summary_modal()` (`l1`, `l2`, `l3`, `l_clean`, `l_meal`), `_open_rent_modal()` (`lv_lbl`, `ul_lbl`, `sum_lbl`), and `_render_phone_app()` (`ok_l`, `d_hdr`).
- Route Phone OS `"log"` tile directly to `_open_phone_os("log")` inline instead of jumping out to `_open_log_modal()`.
- Onboarding (`_refresh_onboarding_texts`, `_build_onboarding_overlay`) & Wardrobe (`_open_wardrobe_modal`): Title Case `"Buat Karakter ART"`, keep concise `"← Judul"` back button, and raise swatch dark-text luminance cutoff from `0.32` -> `0.52` for crisp contrast on medium-saturated colors (`Biru Denim`, `Koral Hangat`, `Manis`, `Toska Rapi`, `Biru Langit`, `Ungu Plum`, `Cokelat Bata`).
- Guide Modal (`_open_guide_modal`): restyle `bank_card` to cozy forest sage (`#1F5B3E`, `#78B08E` border, `#FFF8EE` / `#F6D277` text).
- Spotlight Tutorial (`_build_spotlight_overlay`): restyle `hand_badge` to Warm Cream `#FFF8EE` + Teak `#C69C6D` + Sage `#2D7A53` pointer tint.

### 4. Asset Compression (`godot/assets/lightmaps/*.png.import`)
- Update all 10 lightmap `.import` files from `compress/mode=0` (Lossless) to `compress/mode=2` (VRAM Compressed) + `compress/high_quality=true` and re-import in Godot 4.7.2, verifying `index.pck` shrinks and zero visual banding appears.

## TDD Plan (Stage 3 Red → Green)
Update `godot/tests/run_tests.gd` (replacing `_hp_bottom_left` legacy check & adding **Section 51**):
1. Assert `d_ph["wrap"]` is added inside `dock` (`dock.add_child(...)`) and `_hp_bottom_left` is removed.
2. Assert zero buttons in `main_game.gd` set height `< 44` (`Vector2(..., 36)` / `Vector2(..., 38)`).
3. Assert Phone OS `"log"` routes inline (`_open_phone_os(aid)`), `_open_summary_modal` / `_open_rent_modal` / `d_hdr` set `autowrap_mode`, and all 10 `lightmaps/*.png.import` use `compress/mode=2`.
