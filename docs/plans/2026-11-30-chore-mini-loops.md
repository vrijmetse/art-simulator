# Round 14 — Tactile Chore Mini-Loops & Active Interaction

**Goal:** Transform the core shift chore experience from a passive wait-bar into an engaging, responsive tactile interaction with distinct rhythm and feedback for each chore type, while maintaining seamless touch/mobile support and 100% backward compatibility with automated QA bots.

---

## 1. Context & Baseline
- Currently, approaching a green TorusMesh hotspot and pressing `[E]` / tapping "Kerjakan" starts a passive 3.0s–5.5s timer (`_chore_progress += delta`) with a single optional tap-boost button.
- Baseline insight from market teardown: Discrete physical tactile feedback (rhythm, scrubbing, alignment) dramatically increases session retention and satisfaction.
- Open expansion: This design is not limited to copying existing games; it introduces an original 3-archetype interaction system tailored to domestic household tasks and 3D diorama framing.

---

## 2. Core Architecture: 3 Chore Mini-Loop Archetypes

Each chore in `ChoreEngine.CHORES` maps to one of three mini-loop archetypes:

### Archetype A: Rhythm Sweep ("Ayunan Irama")
- **Applicable Chores:** `sweep_floor`
- **Interaction:** A sweeping pendulum/target bar oscillates horizontally across a central sweet spot.
- **Player Action:** Tap anywhere on the chore widget / press `[E]` when the indicator enters the target zone (3 beats total).
- **Feedback:** Foley swoosh (`_wav_sweep`), dust puff particles, instant +35% chunk progress on "Pas!", visual "Hebat!" / "Kinclong!" popups.

### Archetype B: Scrub & Sizzle Meter ("Gosok & Api Pas")
- **Applicable Chores:** `wash_dishes`, `cook_rice`
- **Interaction:**
  - For `wash_dishes`: 3 lather/scrub targets appear sequentially. Rapid taps or circular motion builds soap lather, clearing each plate instantly.
  - For `cook_rice`: An active heat/stirring gauge oscillates; tapping keeps the needle within the golden temperature zone, preventing scorching and maximizing aroma bonus.
- **Feedback:** Dish clink (`_wav_dish`) / frying sizzle (`_wav_sizzle`), bubble/steam particles, "Bumbu Pas! +Rp X" bonus.

### Archetype C: Crease & Fold Alignment ("Rapikan Kerutan")
- **Applicable Chores:** `iron_laundry`, `make_bed`, `water_plants`
- **Interaction:** 3 wrinkled zones or dry soil spots illuminate in sequence. Tapping them flattens the cloth / drenches the plant.
- **Feedback:** Steam hiss (`_wav_cloth`), smooth flatten tween on props, leaf bounce on watering, "Rapi Sekali!" bonus.

---

## 3. Invariants & Guard Rails (Stage 2 Hardened)

1. **Auto-Complete Fallback (Bot & Casual Safe):**
   - If the player makes zero inputs (or during automated runs like `suite_9_full_loop_e2e` and monkey fuzz), `_chore_progress` still advances naturally at baseline speed (`_chore_progress += delta`) so no player or test is ever soft-locked.
   - `_process()` chore tick is paused when `ui_cover` or `modal_cover` is active so incoming calls/dilemmas never spoil the mini-loop.
2. **Platform & Device Agnostic (Mobile Safe):**
   - Desktop: `[E]`, `Space`, or mouse click on the chore action panel.
   - Mobile: Centered bottom bar kept snug (`width <= 280px`, `height <= 60px`, `offset_bottom = -88px`), strictly avoiding overlap with bottom-left joystick (`offset_right = 116px`) and bottom-right dock (`offset_left = -14px`), with `mouse_filter = Control.MOUSE_FILTER_STOP`.
3. **Economy Stability & Bonus Capping:**
   - Per-chore bonus RP is strictly capped at `2500` Rp max total (matching current `TAP_BOOST_BONUS_RP`), preventing Monte Carlo economy simulation inflation.
4. **Pure Procedural Audio:**
   - Reuses existing synthesized 16-bit PCM WAV streams (`_wav_sweep`, `_wav_dish`, `_wav_sizzle`, `_wav_cloth`, `_wav_coin`). Zero external binary audio bloat.
5. **Canonical Chores Only:**
   - Strictly references the 6 canonical chores in `ChoreEngine.CHORES`. No fictional chore IDs.

---

## 4. Implementation Steps

1. **Core Logic (`godot/src/core/chore_engine.gd`):**
   - Define `CHORE_MINI_LOOPS` dictionary mapping each chore to its archetype (`rhythm`, `scrub`, `align`).
   - Add pure functions:
     - `get_mini_loop_type(chore_id: String) -> String`
     - `evaluate_mini_loop_hit(chore_id: String, state: Dictionary, input_val: float) -> Dictionary` (returning `score`, `progress_boost`, `bonus_rp`, `foley_key`).
2. **HUD & Interaction Widget (`godot/src/scenes/main_game.gd`):**
   - Enhance `_chore_bar_wrap` with dynamic visual indicator nodes (pendulum needle, 3-pip target track).
   - In `_begin_nearest_chore()`, initialize the mini-loop state for the active chore.
   - In `_process()`, animate the active indicator (e.g. rhythmic needle sweep).
   - In `_try_tap_boost()` / action trigger, query `ChoreEngine.evaluate_mini_loop_hit()`, apply instant progress, play archetype foley, and spawn floating feedback text.
3. **TDD Coverage (`godot/tests/run_tests.gd` Section 56):**
   - Test archetype mapping for all 6 chores.
   - Test hit evaluation for perfect, good, and miss windows.
   - Test progression math and bonus calculations.
4. **Full QA Gate & Verification:**
   - Run `run_tests.gd`, `qa_gate.py --skip-live-web`, capture OpenGL3 screenshots during active chore, run Stage 4 diff review, push, deploy, and verify live on `https://game.shr.co.id`.
