# Round 10 — Total "Warm Cream & Teak Cozy" Header, Footer, Title, Onboarding & Phone OS Unification

**Date:** 2026-11-28
**Goal:** Eliminate the remaining dark-navy / neon-yellow developer aesthetic across the **in-game Header, Footer Dock, Portrait HUD layout, Title Screen, Onboarding, Dialogue/Toast/Courier/Spotlight banners, and Phone OS** so 100% of visible UI shares one studio-grade **Warm Cream & Teak Cozy** design language with zero clutter, zero overlap, and >= 4.5:1 contrast.

## Architecture & Changes (`godot/src/scenes/main_game.gd`)

### 1. Unified Header (`_tl_card`, `_tr_vbox`, `_tasks_card`, `_btn_photo`)
- Style `_tl_card`, wallet pill, `_btn_map`, `_btn_photo`, `_btn_settings`, and `_tasks_card` in **Warm Cream (`#FFF8EE` @ 93% alpha) + Teak border (`#C69C6D`) + Espresso ink (`#2D2118`)**, with sage green (`#2D7A53`) Energy bar & warm amber (`#D98A2B`) Mood bar on `#EAE0D0` tracks.
- Remove the orphaned second-row `photo_row` on Landscape: place `_btn_photo` (`Foto`/`Photo`) directly inside `top_r_row` beside `Peta` and `Menu ★`.
- On Portrait (`vp.x < vp.y`), dynamically reparent/arrange `_tr_vbox` into two compact right-aligned rows (`Lv` + `Rp` on row 1, `Peta` + `Foto` + `Menu` on row 2) inside `_apply_mobile_safe_area()` so top-left and top-right HUD never collide (`>= 60px` open gap).
- Remove blurry dark outlines (`_shadow_label(..., 0)` or plain espresso `font_color`) on light cream surfaces so small `11–13px` labels stay razor-sharp.

### 2. Unified Footer (`_br_vbox`, `_hp_bottom_left`, `_joy_base`, `_chore_bar_wrap`, `_courier_toast`)
- Restyle `dock_scrim` & `_hp_bottom_left` in **Warm Cream & Teak (`#FFF8EE` @ 94%, `#C69C6D` border)** with crisp `#2D2118` espresso `12px` dock labels (no dark outline halo!) and soft warm hover (`Color(0.95, 0.89, 0.80)`).
- Keep `_joy_base` (`16..114`) and `_hp_bottom_left` (`124..198`) aligned along the bottom-left edge on both Landscape and Portrait (`>= 140px` clear of bottom-right dock on `720px` portrait).
- Restyle `_toast_panel`, `_chore_bar_wrap`, `_courier_toast`, `_spotlight_card`, and `_dialogue_bar` in Warm Cream & Teak (`#FFF8EE`, `#C69C6D`, `#2D2118`), keeping `_call_banner` urgent warm terracotta (`#B8382A`) for emergency visual pop.

### 3. Title Screen (`_build_title_overlay`), Onboarding (`_build_onboarding_overlay`), & Phone OS (`_build_phone_os_overlay` + `_render_phone_app`)
- **Title Screen:** Warm Cream & Teak card (`#FFF8EE`, `#C69C6D` border), sage green primary CTA (`#2D7A53`), ivory secondary buttons (`#FFFFFF`, `#2D2118`), and matching Warm Cream version/news pills.
- **Onboarding:** Warm Cream & Teak panel, crisp white `LineEdit` (`#FFFFFF`, `#2D2118` ink), sage active buttons, and readable espresso labels.
- **Phone OS:** Warm walnut bezel (`#2E231D`), Warm Cream screen wallpaper (`#FFF8EE`), soft sand status bar (`#EFE3D2`), espresso app labels (`#2D2118`), white cards inside Bank/Shop/Chat/Debt/Log apps, and rounded pill bottom nav.

## TDD Plan (Stage 3 Red → Green)
Add **Section 50** in `godot/tests/run_tests.gd`:
1. Assert HUD cards (`_tl_card`, `dock_scrim`, `hp_panel`, `_tasks_card`), Title, Onboarding, and Phone OS screen use Warm Cream (`Color(1.0, 0.973, 0.933`) / Teak (`Color(0.776, 0.612, 0.427`) styling without legacy `obsidian_gold` dark navy on modal/title/onboarding/HUD panels.
2. Assert `_btn_photo` sits in `top_r_row` on landscape and `_apply_mobile_safe_area()` cleanly handles portrait top-right row wrapping (`_tr_row2` / `photo_row`) and consistent bottom-left Joystick + HP placement.
3. Verify `1590+` Godot TDD, `-- --smoke-test`, `48/48` Vitest, and real Godot Engine screenshots across Title, Onboarding, Home HUD, Shift HUD, Portrait HUD, and Phone OS!
