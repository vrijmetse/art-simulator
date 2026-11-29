# Round 12 — Maximum Realism Character Overhaul + Variant A Onboarding & Guide UI

**Date:** 2026-11-28
**Goal:** Replace the child-proportioned `mh_1000` player body, bucket-gap skirt, hip clip-through, flat-black hair, plastic eyes/skin, and form-like Onboarding/Guide UI with flagship Cozy Sim realism using our existing Blender 4.0.2 + MakeHuman CC0 + Godot 4.7.2 `gl_compatibility` stack.

## Changes

### 1. Realistic Hero Character Rebuild (`godot/blender/build_characters.py`)
- **Base Mesh (`char_art`, `char_art_hijab`, `char_art_pro`, `char_art_elite`):** Switch from `mh_1000.glb` (`1.47 m` tween base) to **`mh_3183.glb`** (`1.69 m` proportional adult female with clean fitted short-sleeve tee). Strip `bob_with_bangs` first and keep `decimate_ratio = 0.78` (`raw_cap = 13800`, split verts `<= 14500`) so face, chest, shoulders, back, and hands stay smooth.
- **Delete Hidden Skirt-Covered Pants + Waist-Centered Skirt (`_build_body_topo_garments`):**
  - Measure true `(waist_cx, waist_cy)` & `(hip_cx, hip_cy)` centers from `body_mesh` instead of assuming `(0, 0)` (eliminating the 7 cm bucket gap behind the lower back).
  - Delete hidden `Pants` polygons below `z_top - 0.01` inside `skirt_cfg` before building `DasterSkirt`, eliminating hip shorts poke-through and freeing ~2,500 verts for torso/face detail.
  - Increase `DasterSkirt` fidelity (`segs = 28, rings = 10` with subtle pleated cloth hem drape) and bake a woven cotton bump/albedo batik texture.
- **Zero Starter Foam Apron + Flush Pro/Elite Apron:**
  - Set `apron=False` on `char_art.glb` and `char_art_hijab.glb` (`starter_kasual` has `has_apron=false`).
  - Tighten `ArtApron` (`+0.008` clearance) and `ApronPocket` (`+0.004` flush) on `char_art_pro.glb` and `char_art_elite.glb`.
- **Feathered Strand Hair + Realistic Indonesian Eyes (`_import_sculpted_hair` + `_fix_mh_materials_and_textures`):**
  - Keep MakeHuman's `1024×1024` `Image_1` strand albedo/alpha (`blend_method='CLIP'`, `alpha_threshold=0.35`, darkened cleanly toward warm Indonesian espresso `#261B17`) and `Image_2` strand normal map instead of replacing hair with solid flat `#1D1614`.
  - Tint bright cyan `iris` textures toward natural warm dark Indonesian brown (`(0.42, 0.30, 0.22)`).
- **Live-Tintable Neutral Batik Base (`generate_batik_1024` + `player_controller.gd`):**
  - Bake `char_art` / `char_art_hijab` batik textures (`daster_art_starter_1024`, `daster_art_hijab_1024`) over a bright tintable cotton base `(0.86, 0.86, 0.86)` with warm parang gold accent `(1.0, 0.92, 0.68)`, and update `player_controller.gd::_apply_outfit_tint()` so `"shirt"` / `"daster"` / `"batik"` materials (excluding apron/collar) modulate cleanly with `tint * 1.15` (clamped) when switching between `Hijau Batik`, `Koral`, `Denim`, and `Marun`.

### 2. Godot Material Polish + Onboarding Portrait Framing (`scene_visuals.gd` + `main_game.gd`)
- Update `scene_visuals.gd` (`apply_unified_material_pass` + `apply_character_polish`) to recognize `"body"` as skin (`roughness = 0.76, specular = 0.18`) and preserve `CLIP`/alpha hair transparency (`alpha_scissor_threshold = 0.35`).
- In `_open_onboarding()`, frame the camera inward from `Vector3(-0.44, 1.30, 2.28)` looking toward `player.position + Vector3(0.46, 0.92, 0.0)` so Mbak Sari sits cleanly on the left framed by the sunlit Kos window/art with **zero right-side sky void**, plus add a subtle portrait fill/rim `OmniLight3D` child inside `_onboarding_wrap` (or toggled cleanly with onboarding visibility) for gentle studio hair/face separation.

### 3. UI Variant A — Onboarding & Guide Modal (`main_game.gd`)
- **Onboarding (`_build_onboarding_overlay` & `_refresh_onboarding_texts`):**
  - Content-hugging card (`right_card`, no `-310..+310` forced stretch / zero dead bottom gap).
  - Clean typographic header (`Buat Karakter ART` + `Kamar Kos · Hari 1` subtitle, removing `gold_pill` fake-button background), concise `← Judul` back button, `EN`/`ID` toggle.
  - Warm quote inset (`#F7ECDC` + sage accent bar), explicit `Nama Panggilan ART` input label, tactile segmented `Cepol / Hijab` toggle, **separated circular `Warna Kulit` chips (`Kuning`, `Sawo`, `Manis`)**, and **4-column circular `Warna Daster Batik` swatch cards (`Hijau Batik`, `Koral`, `Denim`, `Marun`)**.
- **Guide Modal (`_open_guide_modal`):**
  - Header with `Panduan 1/2` pill + step indicator dots (`● ○`).
  - Two-column **Bank Desaku** passbook card (`Rp 72.350` on left; recessed goal box + deadline + live `ProgressBar` `remitted / target` on right for Guide 1, clean status highlight for Guide 2).
  - Balanced side-by-side footer (`Catatan Budaya Indonesia` in Warm Cream `#EFE3D2` on left + `Lanjut (2/2) →` Sage CTA on right — removing the stretched ice-blue bar).

## TDD Plan (Stage 3 Red → Green)
Add **Section 52** in `godot/tests/run_tests.gd`:
1. Assert `char_art.glb` has zero `ArtApron` / `ApronPocket` meshes (`starter_kasual` apron-free), `split_verts <= 14500`, and `DasterSkirt` center aligns within `<= 0.035m` of pelvis/waist center (`cy`) with zero protruding hip shorts outside `DasterSkirt` radius.
2. Assert `SculptedHair` on `char_art.glb` preserves a textured material (`albedo_texture != null`) rather than flat matte color.
3. Assert `player_controller.gd` `_apply_outfit_tint()` supports live tinting on `"batik"` / `"daster"` / `"shirt"` materials.
4. Assert `main_game.gd` implements Variant A Onboarding (`Nama Panggilan ART`, separate Skin & Daster swatch sections, no `gold_pill` header wrapper) and Guide Modal two-column passbook `ProgressBar` + Warm Cream secondary button.
