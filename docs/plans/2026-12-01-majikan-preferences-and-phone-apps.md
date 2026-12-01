# Round 19 — Majikan Family Preferences, Weekly Review Card (Gap G2) & Phone OS Apps: Kalender, Ulasan, Papan (Gap G8)

**Goal:** Implement employer family preference profiles with weekly review report cards (G2) and integrate the 3 missing apps in Phone OS (G8): Shift Calendar (`calendar`), Client Reviews (`reviews`), and Local Leaderboard (`leaderboard`).

---

## 1. Context & Baseline
- **Gap G2 (Employer Preferences & Weekly Review Card):** Warung Life has rich customer patience and review cards that shape crowd and tip multipliers. We add structured employer preference tags (e.g. speed vs perfectionist) and generate a weekly review card every 7 days.
- **Gap G8 (Phone OS 3 Missing Apps):** Phone OS currently has 10 apps. We expand it to 13 apps by adding `calendar`, `reviews`, and `leaderboard`, fully surfacing the review cards and community standing.

---

## 2. Design Specification

### 2.1 Core Module: `godot/src/core/majikan_reviews.gd`
- **Preferences Map (Aligned with `MajikanProfiles.PROFILES`):**
  - `ibu_kos_melati`: Focus: `tidiness`. Preference quote: *"Kamar rapi dan wangi bikin hati tenang."* (+15% tip for high mood).
  - `pak_agus_kampung`: Focus: `cooking`/`scrub`. Preference quote: *"Dapur bersih tanda berkah rezeki."* (Keluarga Pak Agus & Ibu Tini).
  - `keluarga_budi_36`: Focus: `ironing`/`align`. Preference quote: *"Lipatan rapi dan baju licin nomor satu."* (Ibu Sari & Pak Budi).
  - `bu_ratna_45`: Focus: `speed`/`punctuality`. Preference quote: *"Cepat, tanggap, dan efisien untuk keluarga sibuk."*
  - `keluarga_wijaya_elite`: Focus: `perfection`. Preference quote: *"Detail dan ketepatan waktu adalah standar kami."*
- **Methods:**
  - `generate_shift_review(prof_id: String, mood: int, clean_pct: float, day: int, locale: String) -> Dictionary`
  - `compute_weekly_report(reviews: Array, day: int, locale: String) -> Dictionary` (gracefully handles empty reviews with 0-division safety)
  - `get_local_leaderboard(player_save: Dictionary, locale: String) -> Array[Dictionary]`
  - `get_shift_calendar(day: int, tier_id: String, locale: String) -> Array[Dictionary]`

### 2.2 Phone OS Apps in `main_game.gd`:
- Grid adapts: `columns = 5 if is_land else 3` in Phone OS home.
- `_phone_os_app == "calendar"`: Renders 7-day rolling schedule (Day name, shift, gotong royong, paydays).
- `_phone_os_app == "reviews"`: Renders average stars, latest employer review bubbles, and weekly report card (clean empty state if no reviews yet).
- `_phone_os_app == "leaderboard"`: Renders Papan Peringkat RT 04 with rank #1-5, badges, XP, and player position.

---

## 3. Invariants & Guard Rails (Stage 2 Hardened)

1. **Save Schema Safety & Capping:**
   - Whitelist in `Progression.create_player_save()` and `SaveStore.sanitize()`:
     - `"employer_reviews": []` (capped at max 10 Dictionary items)
     - `"weekly_reports": []` (capped at max 10 Dictionary items)
2. **Mobile 390x844 Layout:**
   - Grid columns in Phone OS home: `columns = 5 if is_land else 3`.
   - All review cards and calendar items autowrap text and expand horizontally without clipping.
3. **Automated QA & Fuzzing Safety:**
   - Update `godot/tests/qa_metrics.gd` to include `calendar`, `reviews`, `leaderboard` in `suite_3_ui_layout`, `suite_5_lqa`, and `suite_8_monkey_fuzz`.
4. **Bilingual Parity & Glyph Safety:**
   - 100% ID and EN text for all review templates, calendar labels, and leaderboard titles.
   - Zero Unicode emojis (to avoid DejaVuSans tofu). WCAG contrast >= 4.5:1.

---

## 4. Implementation Steps

1. **`godot/src/core/majikan_reviews.gd`:**
   - Define employer preferences, review generator, weekly report math, calendar schedule, and leaderboard rankings.
2. **`godot/src/core/progression.gd` & `godot/src/core/save_store.gd`:**
   - Whitelist `employer_reviews` and `weekly_reports`.
   - In `_finish_shift()`, generate and append shift review.
3. **`godot/src/scenes/main_game.gd`:**
   - Register `calendar`, `reviews`, `leaderboard` in Phone OS apps list.
   - Implement rendering blocks for the 3 apps.
4. **TDD Coverage (`godot/tests/run_tests.gd` Section 61):**
   - Test review generation, weekly report calculation, calendar generation, and leaderboard sorting.
   - Test save sanitization and capping.
5. **Verification:**
   - Stage 2 review, Stage 4 code review, 11-suite offline QA, Web/APK export, Coolify deploy, 12-suite live QA gate.
