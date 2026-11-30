# Round 15 — Quality-Challenge Career Promotions (Gap G7)

**Goal:** Transform career tier promotion from a passive XP gate into a purposeful mastery milestone by introducing rotating Quality Challenges (e.g. perfect shifts, 5-star streaks, tactile master hits, savings goals) while maintaining 100% backward compatibility with automated QA gates and Monte Carlo economy simulations.

---

## 1. Context & Rationale
- **Current State:** Promotion through the 5 career tiers (`kamar_kos` -> `kampung` -> `perumahan_36` -> `perumahan_45` -> `cluster_elite`) is granted purely upon crossing XP thresholds (0, 80, 200, 600, 1400 XP).
- **Gap G7 Insight (from Warung Life teardown):** Level advancement requires deliberate craftsmanship — completing quality challenges (e.g. streaks without balks, perfect customer handling) alongside volume.
- **ART Simulator Identity:** Domestic ART career progression should reflect genuine household trust and skill mastery: zero complaints on a shift, consecutive 5-star employer ratings, mini-loop mastery, and financial discipline.

---

## 2. Design Specification: Tier Quality Challenges

Each tier defines an explicit Quality Challenge in `CareerTiers.TIERS`:

| Tier ID | Min XP | Challenge Key | Description (ID) | Description (EN) | Condition Checked |
|:---|:---:|:---|:---|:---|:---|
| `kamar_kos` | 0 | `none` | Dasar Pemula | Starter Tier | Always met |
| `kampung` | 80 | `shift_sempurna` | 1 Shift Sempurna (0 komplain / kelalaian) | 1 Perfect Shift (0 complaints/penalties) | `save.perfect_shifts_count >= 1` |
| `perumahan_36` | 200 | `streak_bintang_5` | 2 Shift berturut-turut Rating 5 Bintang | 2 Consecutive 5-Star Shifts | `save.five_star_streak >= 2` |
| `perumahan_45` | 600 | `ahli_taktil` | 8x Ketukan Pas Banget pada Mini-Loop | 8 Sweet Spot Hits on Mini-Loops | `save.shift_boost_count >= 8` |
| `cluster_elite` | 1400 | `reputasi_emas` | 5 Shift Sempurna & Tabungan Rp 3.000.000 | 5 Perfect Shifts & Rp 3,000,000 Savings | `save.perfect_shifts_count >= 5` AND `save.balance_rp >= 3000000` |

---

## 3. Invariants & Guard Rails (Stage 2 Hardened)

1. **Test-Safe & Backward Compatible:**
   - Existing pure function `CareerTiers.can_access_tier(tier_id: String, xp: int) -> bool` is preserved and continues checking `xp >= min_xp`.
   - New function `CareerTiers.is_challenge_met(tier_id: String, save_dict: Dictionary) -> bool` and `CareerTiers.can_promote_to_tier(tier_id: String, save_dict: Dictionary) -> bool` perform the composite check (`xp >= min_xp` AND challenge met).
   - `Progression.select_job_tier(save, tier_id, enforce_challenges: bool = false)` defaults to `false` so automated bot tests (`suite_6_economy_sim`, `suite_9_full_loop_e2e`) remain 100% green without modification.
2. **Save Schema & Whitelist Integrity (`save_store.gd` & `progression.gd`):**
   - Keys added to both `Progression.create_player_save()` and `SaveStore.sanitize()`:
     - `"perfect_shifts_count": 0`
     - `"five_star_streak": 0`
     - `"unlocked_challenges": []`
   - Canonical money key is strictly `balance_rp` (never fictional `bank_balance`).
3. **Rigorous Shift Evaluation Rules:**
   - **5-Star Shift:** `Progression.trust_to_stars(mood) >= 5`.
   - **Perfect Shift:** Shift completed (`aborted == false`), not fired (`fired == false`), and no penalty deductions (`shift.get("penalties_rp", 0) == 0`). Increments `perfect_shifts_count += 1`.
   - **Streak Rules:** If 5-star shift, `five_star_streak += 1`. If shift completed with `< 5` stars or player fired, `five_star_streak = 0`. Aborted shifts do not increment streak.
4. **UI & Mobile 390x844 Layout:**
   - In `_open_career_modal()`, challenge text is placed inside the card body with `autowrap_mode = TextServer.AUTOWRAP_WORD_SMART` to prevent button crowding on narrow viewports.
5. **Zero Economy Disruption:**
   - No changes to base pay or expense math; preserves Monte Carlo economy simulation in `suite_6_economy_sim`.

---

## 4. Implementation Plan

1. **`godot/src/core/career_tiers.gd`:**
   - Add challenge metadata (`challenge_id`, `challenge_label_id`, `challenge_label_en`, `challenge_target`) to each tier in `TIERS`.
   - Implement `get_tier_challenge(tier_id: String) -> Dictionary`.
   - Implement `is_challenge_met(tier_id: String, save_dict: Dictionary) -> bool`.
   - Implement `can_promote_to_tier(tier_id: String, save_dict: Dictionary) -> bool`.
2. **`godot/src/core/progression.gd` & `godot/src/core/save_store.gd`:**
   - Add new fields to `create_player_save()` and `SaveStore.sanitize()`.
   - Add `evaluate_shift_quality_challenges(save_dict: Dictionary, shift_result: Dictionary) -> Dictionary`.
   - Update `select_job_tier(save, tier_id, enforce_challenges: bool = false)`.
3. **`godot/src/scenes/main_game.gd`:**
   - In `_finish_shift()`, call `Progression.evaluate_shift_quality_challenges()` to update streak and counts.
   - In `_open_career_modal()`, display the challenge requirement and completion status badge.
4. **TDD Coverage (`godot/tests/run_tests.gd` Section 57):**
   - Test challenge definitions for all 5 tiers.
   - Test condition evaluation for each challenge type.
   - Test save dictionary state transitions and sanitization.
5. **Full Automated QA & Live Deploy:**
   - Run 11 offline suites (`qa_gate.py --skip-live-web`), export Web and Android APK, execute Stage 4 diff review, push, deploy to Coolify, and verify live 12-suite scorecard on `https://game.shr.co.id`.
