# Round 22 — Citizen Affinity Meter (`bar_akrab`, Dimensi 2) & Off-Shift Foraging Side-Hustle (`hasil_alam`, Dimensi 4)

**Goal:** Implement citizen relationship affinity bars (`bar_akrab`) and off-shift alley foraging/recycling spots (`hasil_alam`) to bring tactile community depth and authentic side activities matching *Warung Life Simulator*.

---

## 1. Context & Baseline
- **Forensic Teardown Finding 2 (`bar_akrab.gdc`):** Citizens in Warung Life possess persistent affinity levels that progress through relationship tiers (*Asing* -> *Kenal* -> *Akrab* -> *Keluarga*), unlocking increased tips and relationship badges.
- **Forensic Teardown Finding 4 (`hasil_alam.json`):** Outside work, players can engage in small off-shift gathering activities (picking fruits, fishing) for extra pocket money and snacks. For an Indonesian domestic helper (ART) in a kampung setting, gathering recyclable cardboard/plastic (`rongsok`) to sell to tukang loak, and picking fresh pandan/herbal leaves from porch planters for energy tea, is culturally authentic and deeply satisfying.

---

## 2. Design Specification

### 2.1 Citizen Affinity System (`godot/src/core/neighborhood.gd`):
- Save State Schema:
  - `"citizen_affinity": Dictionary` mapping `npc_id` -> integer `0..100` (defaults to `0`).
- Affinity Tiers:
  - `0..24`: *Warga Baru* / *Newcomer* (default)
  - `25..49`: *Kenal* / *Acquaintance* (+5% tip bonus)
  - `50..74`: *Akrab* / *Friendly* (+15% tip bonus)
  - `75..100`: *Keluarga Dekat* / *Like Family* (+25% tip bonus)
- Growth Rules:
  - Greeting an NPC on the street: `+3` affinity.
  - Resolving a neighbor quest: `+15` affinity.
- Helper Methods in `neighborhood.gd`:
  - `get_affinity(save: Dictionary, npc_id: String) -> int`
  - `get_affinity_tier(affinity: int, locale: String) -> Dictionary` (returns `tier_id`, `label`, `tip_mult`)
  - `add_affinity(save: Dictionary, npc_id: String, delta: int) -> Dictionary`
- Phone OS UI:
  - In `chat` app's `"direct"` tab, display each neighbor's affinity meter bar (`[Akrab 62/100]`), relationship tier badge, and quick greeting shortcut. This keeps RT Group chat clean while giving a dedicated relationship book!

### 2.2 Off-Shift Gathering Spots (`godot/src/core/side_foraging.gd` & `main_game.gd`):
- Module `godot/src/core/side_foraging.gd`:
  - Spots:
    - `rongsok`: Corner of the alley (Kardus & Botol Bekas). Costs `4` energy, `10` game minutes. Yields `Rp 12.000` + `8 XP`. Cooldown: 1x per day.
    - `herbal`: Porch planter pots (Pandan & Jeruk Purut). Costs `3` energy, `5` game minutes. Restores `+12` mood and `+10` energy (Air Seduhan Herbal). Cooldown: 1x per day.
  - Methods:
    - `can_gather(save: Dictionary, spot_id: String) -> Dictionary`
    - `perform_gather(save: Dictionary, spot_id: String, locale: String) -> Dictionary`
- Interactive Portals in `main_game.gd`:
  - In Street mode: spawn `"portal_rongsok"` at `Vector3(-3.8, 0.0, 0.95)` (safe across all street walk bounds including `cluster_elite` `z ∈ [-0.45, 1.10]`).
  - In Home mode: spawn `"portal_herbal"` with room tier awareness (`Vector3(0.75, 0.0, -0.2)` if `is_small_art` else `Vector3(1.35, 0.0, -0.2)`).
  - Approaching and tapping activates the gathering action with float popups, sound effects, and daily log entries!

---

## 3. Invariants & Guard Rails

1. **Save Schema Safety:**
   - Whitelist in `Progression.create_player_save()` and `SaveStore.sanitize()`:
     - `"citizen_affinity": {}` (sanitized integer values clamped `0..100`).
     - `"daily_gathered_spots": {}` (sanitized day-stamps).
2. **Energy Guard:**
   - Cannot gather if `energy < cost`. Shows low energy toast cleanly.
3. **Automated QA & Fuzzing Safety:**
   - Gathering actions are non-blocking atomic functions. Fuzzers and E2E bots will not hang.
4. **Bilingual Parity:**
   - 100% ID and EN strings for all tier names, gathering toasts, and log descriptions.

---

## 4. Implementation Steps

1. **`godot/src/core/neighborhood.gd`:**
   - Implement affinity tracking, tiers, and tip multipliers.
2. **`godot/src/core/side_foraging.gd`:**
   - Implement foraging spots logic, rewards, energy deduction, and daily cooldowns.
3. **`godot/src/core/progression.gd` & `godot/src/core/save_store.gd`:**
   - Whitelist and sanitize `citizen_affinity` and `daily_gathered_spots`.
4. **`godot/src/scenes/main_game.gd`:**
   - Spawn gathering portals in street and home mode.
   - Display affinity progress bars in Phone OS `chat`.
5. **TDD Coverage (`godot/tests/run_tests.gd` Section 64):**
   - Test affinity tier calculations, growth caps, and tip multipliers.
   - Test foraging execution, energy guards, and daily cooldown resets.
6. **Verification:**
   - Stage 2 plan review, Stage 4 code review, 11-suite offline QA, Web/APK export, Coolify deploy, 12-suite live QA gate.
