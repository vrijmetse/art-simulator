# Indonesian Character Skin Tones & Vibrant PBR Shading Remaster

**Goal:** Correct character skin tones across all 3D character models and textures from an unnatural, crushed dark brown (`#613421`, RGB ~97, lightness ~28%) to authentic, diverse, and vibrant Indonesian skin tones (*Kuning Langsat*, *Sawo Matang*, and *Manis*), while refining PBR skin material shading with warm subsurface rim light.

---

## 1. Problem Analysis & Baseline
1. **Texture Crushing:**
   - 10+ MakeHuman model skin textures (`char_art`, `char_art_hijab`, `char_art_pro`, `char_art_elite`, `char_agus`, `char_dewi`, `char_ibu`, `char_kakak`, `char_ojek`, `char_rina`, `char_pelajar`, `char_kurir`) have average diffuse RGB `(97, 50, 32)` / Hex `#613220`.
   - In PBR rendering, texture albedo is multiplicative with material color. When the texture itself is capped at 0.38 lightness, no material tint in code can produce *Kuning Langsat* or authentic *Sawo Matang*.
2. **PBR Skin Shading:**
   - `scene_visuals.gd` sets `roughness = 0.72` and `metallic_specular = 0.18` with no rim light on skin, absorbing light and flattening character faces.
3. **Player Tint Formula in `player_controller.gd`:**
   - Luminance scaling `clampf(lum_s * 1.03, ...)` multiplies against the crushed texture, unable to reach bright warm golden tones.

---

## 2. Technical Solution Architecture

### 2.1 Authentic Indonesian Skin Tone Palette & Legacy Migration
- **Kuning Langsat (Fair Warm Golden):** Hex `#EBB894` / RGB `(235, 184, 148)` (Lightness ~75%).
- **Sawo Matang (Canonical Warm Indonesian Tan):** Hex `#CA8E5E` / RGB `(202, 142, 94)` (Lightness ~60%).
- **Manis (Deep Sunkissed Bronze):** Hex `#A86C42` / RGB `(168, 108, 66)` (Lightness ~45%).
- **Legacy Hex Migration (`save_store.gd`):**
  - `#B87A4B` / `#C68B59` -> `#CA8E5E`
  - `#D49E72` -> `#EBB894`
  - `#8F5733` -> `#A86C42`
  - Default skin fallback in `progression.gd`, `save_store.gd`, `player_controller.gd`, `main_game.gd`, `share_card.gd` updated to `#CA8E5E`.

### 2.2 Texture Remastering Script (`scripts/remaster_skin_textures.py`)
- Processes all 15 character diffuse textures in `godot/assets/models/*_Image_0_warm.png`:
  - `char_art`, `char_art_hijab`, `char_art_pro`, `char_art_elite`
  - `char_agus`, `char_budi`, `char_dewi`, `char_hendra`, `char_ibu`, `char_kakak`
  - `char_kurir`, `char_ojek`, `char_pak_rt`, `char_pelajar`, `char_rina`
- **Non-Linear Tone Mapping & Soft Feature Masking:**
  - Converts pixel values to HSV.
  - Masks skin vs deep features: dark features ($V < 0.16$, nostrils/creases/eyebrows) and saturated lip accents ($H < 0.03$ or $H > 0.95$) are protected with soft transition weight.
  - Applies non-linear gamma curve ($V' = V^{0.60} \times \text{boost}$) to skin pixels, lifting midtones smoothly from ~0.28 to ~0.60 while preventing highlight blowout ($V' \le 1.0$).
  - Overwrites textures in place, then invokes `godot --headless --editor --quit` to regenerate all `.godot/imported/*.ctex` files.

### 2.3 Shading & Tint Calibration (`player_controller.gd` & `scene_visuals.gd`)
- In `player_controller.gd`:
  - Calibrate `base_lum := Color.html("#CA8E5E").get_luminance()`.
  - For `albedo_texture != null`, compute relative ratio `skin_col / Color.html("#CA8E5E")` clamped to `[0.70, 1.25]`.
- In `scene_visuals.gd` (applied identically in BOTH `apply_unified_material_pass` and `apply_character_polish`):
  - For skin surfaces (`"skin" in m_low or "body" in m_low`):
    - `sm.roughness = clampf(sm.roughness * 0.85, 0.48, 0.60)`
    - `sm.metallic_specular = 0.28`
    - `sm.rim_enabled = true; sm.rim = 0.20; sm.rim_tint = 0.45`

### 2.4 Onboarding Parity (`main_game.gd`)
- Maintain compact labels to prevent mobile $390\text{px}$ overflow:
  - `{"id": "Kuning", "en": "Fair", "hex": "#EBB894"}`
  - `{"id": "Sawo Matang", "en": "Sawo", "hex": "#CA8E5E"}`
  - `{"id": "Manis", "en": "Deep", "hex": "#A86C42"}`

---

## 3. Strict TDD Plan (Section 66 in `tests/run_tests.gd`)
- Assert calibrated hex constants in `Progression` / `PlayerController` / `MainGame`.
- Assert texture average luminance is above 0.50 (uncrushed) across all character diffuse textures.
- Assert skin tint application produces valid non-crushed albedo color.

---

## 4. Verification & QA Gate
- Godot headless TDD: 1793+ assertions pass.
- 12 QA suites pass (including UI layout, contrast, and visual AI).
- Dual-viewport captures (1280x720 & 390x844) analyzed via `vision_analyze` to verify visually pleasing, natural Indonesian characters.
- Live deploy to `https://game.shr.co.id` and verification.
