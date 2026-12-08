# Browser Fluidity & Vibrant Tropical Color Grading Architecture Plan

**Goal:** Elevate *ART Simulator (Cozy Homekeeper)*'s web browser performance to fluid 60 FPS and match *Warung Life Simulator*'s rich, vibrant, colorful Indonesian aesthetic without regressing visual fidelity, breaking automated QA gates, or degrading native APK builds.

---

## 1. Problem Diagnosis & Root Causes
1. **Retina Fillrate Bottleneck in Mobile WebGL2:**
   - `window/stretch/mode="canvas_items"` renders the 3D scene at full physical display resolution. On modern phones with Device Pixel Ratio (DPR) 2.5–3.0, the 3D diorama renders at $1080 \times 2400$ (over 2.6 million 3D fragments per frame) in a single-threaded WebAssembly WebGL2 context.
2. **Heavy Full-Framebuffer Copy in `SharpenPost`:**
   - `hd_sharpen.gdshader` samples `hint_screen_texture` 5 times per fragment every frame, forcing a costly `glBlitFramebuffer` / `glCopyTexSubImage2D` sync stall on mobile GPUs.
   - Line 30 tints the output with `warm_tint = mix(vec3(0.96, 0.90, 0.84), ...)` which desaturates colors and washes out tropical vibrancy into a muddy sepia.
3. **Heavy Directional Shadow Pass:**
   - `lights_and_shadows/directional_shadow/size = 2048` executes a 2048x2048 shadow render pass every frame on mobile WebGL2.
4. **Desaturated Lighting vs Indonesian Tropical Palette:**
   - MakeHuman PBR diffuse textures and linear environment adjustments lack the punchy saturation of Indonesian tropical sunlight and painted digital illustration styles (greens, sky blues, warm golden terracotta).

---

## 2. Technical Architecture & Modifications

### 2.1 Adaptive 3D Viewport Scaling & Directional Shadow Atlas (`main_game.gd`)
- In `_on_viewport_size_changed()` and `_ready()`:
  - Detect platform: `var is_web := OS.has_feature("web")` and `var is_mobile := OS.has_feature("mobile") or DisplayServer.is_touchscreen_available()`.
  - On mobile web / mobile viewports ($w < 768$ or touch available):
    - Set `get_viewport().scaling_3d_mode = Viewport.SCALING_3D_MODE_BILINEAR`.
    - Set `get_viewport().scaling_3d_scale = 0.82` (reduces 3D pixel fill by ~33%, cutting frame time nearly in half while keeping UI at 100% native crispness).
    - Set `RenderingServer.directional_shadow_atlas_set_size(1024, true)` to directly reduce shadow map overhead in WebGL2 (rather than relying on `.mobile` override which doesn't trigger on web).
  - On desktop web ($w \ge 768$ and mouse):
    - Set `get_viewport().scaling_3d_scale = 1.0`.

### 2.2 Post-Processing Optimization & Color Cleanup (`hd_sharpen.gdshader` & `main_game.gd`)
- In `main_game.gd`:
  - When `is_mobile` is true: disable `$SharpenPost.visible = false` to eliminate the heavy `glBlitFramebuffer` copy stall on mobile GPUs.
- In `hd_sharpen.gdshader`:
  - Remove `warm_tint = mix(vec3(0.96, 0.90, 0.84), ...)` to eliminate color muddying.
  - Preserve clean contrast-adaptive sharpening without color cast.

### 2.3 Preserving AgX Tonemapper & Vibrant Tropical Indonesian Grading (`atmosphere.gd`)
- **Keep `Environment.TONE_MAPPER_AGX`** (Godot 4.7 standard, matching `main_game.tscn:22` and `run_tests.gd:1171`):
  - Avoids runtime tonemapper switch and WebGL2 shader recompilation stutter.
  - AgX excels at handling saturated colors in bright tropical sunlight without clipping to white.
  - Tune `env.tonemap_exposure = 1.02` and `env.tonemap_white = 1.4`.
- Tune `adjustment_saturation` and `adjustment_contrast` across all daylight phases:
  - `pagi`: `adj_sat = 1.22`, `adj_con = 1.10`, `sun_col = Color(1.0, 0.88, 0.68)`, `sky_top = Color(0.18, 0.58, 0.96)`
  - `siang`: `adj_sat = 1.25`, `adj_con = 1.10`, `sun_col = Color(1.0, 0.94, 0.78)`, `sky_top = Color(0.16, 0.58, 0.98)`
  - `sore`: `adj_sat = 1.24`, `adj_con = 1.12`, `sun_col = Color(1.0, 0.70, 0.42)`, `sky_top = Color(0.24, 0.36, 0.72)`
  - `malam`: `adj_sat = 1.16`, `adj_con = 1.12`, `sky_top = Color(0.10, 0.16, 0.36)`
- Boost foliage and ground vibrancy in `scene_visuals.gd` so plants and grass pop with rich tropical green.

---

## 3. Strict TDD Plan (Section 67 in `tests/run_tests.gd`)
- Verify `atmosphere.gd` sets `adj_sat >= 1.20` on siang and pagi.
- Verify `main_game.gd` applies valid `scaling_3d_scale` within `[0.75, 1.0]`.
- Verify `SharpenPost` disables muddy tint.
- Verify 1798+ existing TDD tests pass without regression.

---

## 4. Verification & QA Gate
- Pre-deploy 11 QA suites PASS (0 violations).
- Dual-viewport capture verification via `vision_analyze` at 1280x720 and 390x844.
- Live deploy to `https://game.shr.co.id` and 12-suite live verification.
