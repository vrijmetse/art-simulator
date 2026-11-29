# Plan: Close Remaining QA Gaps (Full-Loop E2E, Vision AI Audit, Mobile 4G/Portrait Web, Audio & Onboarding Camera Fix)

## Goal
Close the 4 remaining automatable QA gaps on top of the existing 8-suite `qa_gate`:
1. **Closure 1 (`suite_9_full_loop_e2e` + Employer House Perf + Onboarding Camera Fix):** Full-loop live gameplay playthrough (`Onboarding -> Street -> Employer Shift -> Chores -> Settle -> Home Remittance -> Save/Reload`) + Employer House rendering telemetry + fix `main_game.gd:1579-1580` `_process()` lerping the onboarding camera back to the old exterior-showing coordinates.
2. **Closure 2 (`scripts/qa_vision_audit.py` + `capture_qa_scenes.gd`):** Multi-scene live OpenGL3 screenshot capture (Home, Onboarding, Street, Shift, Walk Stride, Guide) scored blindly by Gemini Vision (`>= 8.5/10` bar for 3D clipping, lighting, UI polish).
3. **Closure 3 (`scripts/qa_live_web.py` Mobile Portrait & 4G Wire Audit):** Add CDP `Emulation.setDeviceMetricsOverride(390, 844, mobile=true)` + `Emulation.setTouchEmulationEnabled(true)` + `Network.responseReceived` (`0` HTTP >=400) + compressed wire size measurement (`gzip`/`br` `.pck` download MB & 4G ETA).
4. **Closure 4 (`suite_11_audio_feel`):** Runtime audit of all procedural `AudioStreamWAV` assets (non-null, non-empty, zero NaN/clipping) + `_unlock_audio()`, mute/BGM toggle persistence, and player silencing when muted.

## File Ownership
- `godot/src/scenes/main_game.gd` — Fix `_process()` onboarding camera lerp target (`1579-1580`) to match `_open_onboarding()` inward Kos framing.
- `godot/tests/qa_metrics.gd` — Expand `suite_1_performance` with Employer Shift stage; add `suite_9_full_loop_e2e` and `suite_11_audio_feel`; add public `audit_audio_streams(game)` helper for TDD.
- `godot/tests/capture_qa_scenes.gd` — Capture 6 multi-scene OpenGL3 screenshots into `$TMPDIR/qa_vision/`.
- `scripts/qa_vision_audit.py` — Score the 6 captured screenshots via Gemini Vision (`>= 8.5/10` threshold) reading `GEMINI_API_KEY` from `MEMORY.md` safely (never hardcoded).
- `scripts/qa_live_web.py` — Add mobile portrait (`390x844` touch) CDP pass, `Network.responseReceived` 4xx/5xx guard, and compressed `.pck` wire size + 4G ETA metric.
- `scripts/qa_gate.py` — Wire `suite_10_visual_ai` (optional `--skip-vision` flag) and propagate `suite_9_full_loop_e2e` / `suite_11_audio_feel`.
- `godot/tests/run_tests.gd` (Section 54) + `tests/test_qa_gate.py` — TDD tests first (RED -> GREEN).

### Stage 2 Review Resolutions Applied
- **Closure 1 (`suite_9_full_loop_e2e`):** Position player at a live hotspot, call `_begin_nearest_chore()`, advance `_process(delta)` past `_chore_duration` so `_finish_active_chore()` completes naturally (`completed_ids.size() >= 1`), then call `_finish_shift()`, dismiss any post-shift summary/rent/levelup modal, and verify Home Remittance + `SaveStore` save/reload round-trip.
- **Closure 4 (`suite_11_audio_feel`):** Decode 16-bit signed LE PCM samples from `AudioStreamWAV.data` to verify non-silent valid waveforms; temporarily ensure `game._smoke_mode = false` during `_unlock_audio()` and mute/BGM toggle persistence assertions.
- **Closure 2 (`scripts/qa_vision_audit.py`):** Resolve `GEMINI_API_KEY` from env / `.env` / `MEMORY.md` with graceful reporting on missing key or HTTP 429; keep 6 PNGs under Gemini's 20 MB inline limit.
- **Closure 3 (`scripts/qa_live_web.py`):** Stream compressed `GET /index.pck` (`Accept-Encoding: gzip, br`) in 65536-byte chunks (`timeout=60`) without full RAM buffering.
- **Onboarding Camera Symmetry (`main_game.gd:1579-1580`):** Align `_process()` onboarding lerp vectors (`ob_cam_target`, `ob_look_target`) with `_open_onboarding()`'s inward Kos framing.

## Verification Plan
- Red TDD first (`Section 54` + `tests/test_qa_gate.py`) confirming new helpers & camera fix checks fail before implementation.
- Run `python3 scripts/qa_gate.py --url https://game.shr.co.id` after export + deploy, inspect all 6 live Vision screenshots directly with `vision_analyze`, and deliver human blind-playtest checklist for Gap 5.
