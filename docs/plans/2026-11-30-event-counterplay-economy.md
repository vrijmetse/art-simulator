# Round 16 — Event Counterplay Upgrades & Dilemmas (Gap G3)

**Goal:** Elevate kos upgrades from passive stat-sticks into strategic risk-mitigation decisions by introducing dedicated household counterplay upgrades (e.g. Emergency Genset/Battery, Backup Water Tank, Double Lock Security) that directly counter and resolve negative shift/kos dilemmas.

---

## 1. Context & Rationale
- **Current State:** Kos upgrades (`kipas_angin`, `kasur_empuk`, etc.) only provide passive stat bumps (+energy, +mood, +tip multiplier).
- **Gap G3 Insight (from Warung Life teardown):** Random events (outages, thugs, rain floods) become meaningful purchasing motivations because specific upgrades (`genset`, `cctv`, `tandon`) act as hard counters, converting panic into prestige and bonuses.
- **ART Simulator Domestic Identity:** In Indonesian households and boarding rooms (*kos-kosan*), unpredictable disruptions (mati listrik bergilir, air PAM mati, kucing liar/keamanan gang) are authentic daily realities. An ART equipped with practical backup infrastructure shines brightly in employers' eyes.

---

## 2. Design Specification: Upgrades & Counterplay Mapping

### New Kos Upgrades in `Progression.KOS_UPGRADES`:

| Upgrade ID | Cost (Rp) | Passive Stats | Counterplay Target | Label (ID) | Label (EN) |
|:---|:---:|:---|:---|:---|:---|
| `gembok_ganda` | 85.000 | +5 Mood | `dilemma_kos_intruder` | Gembok & Kunci Ganda Kokoh | Heavy Padlock & Double Lock |
| `tandon_air` | 185.000 | +10 Energy, +5 Mood | `dilemma_air_mati` | Tandon Air Cadangan (Toren) | Backup Water Storage Tank |
| `genset_mini` | 295.000 | +15 Energy, +8 Mood, +5% Tips | `dilemma_mati_listrik` | Genset & Aki Mini Darurat | Mini Generator & Backup Battery |

### New Domestic Disruption Dilemmas in `HouseholdDilemmas.DILEMMAS`:

1. **`dilemma_kos_intruder` (Kucing Liar & Angin Mengacak Teras Kos):**
   - **Tier ID:** `"kamar_kos"`
   - **Speaker ID:** `"ibu_melati"`
   - **Scenario:** Kucing liar dan angin malam mengacak-acak jemuran dan teras kos.
   - **Choice 0:** Bersihkan Ulang Sendiri (-10 Energi, +5 Mood, 0 Rp).
   - **Choice 1:** Pasang Ganjal Pintu Sementara (-5 Energi, +8 Mood, 0 Rp).
   - **Choice 2 (Requires `gembok_ganda`):** *"Gembok Teras Terkunci Rapat"* (0 Energi hilang, +12 Mood, +20 XP, +Rp 15.000, "Teras aman terjaga!").

2. **`dilemma_air_mati` (Air PAM Padam / Toren Kering):**
   - **Tier ID:** `"kampung"`
   - **Speaker ID:** `"ibu_tini"`
   - **Scenario:** Keran air mendadak mati saat cucian piring dan baju menumpuk.
   - **Choice 0:** Beli Air Jeriken Keliling (-Rp 15.000, +10 XP, +4 Trust).
   - **Choice 1:** Tunda Mencuci Hingga Sore (-6 Mood, -5 Trust).
   - **Choice 2 (Requires `tandon_air`):** *"Buka Kran Bypass Tandon Cadangan"* (+Rp 25.000 bonus majikan, +12 Trust, +25 XP, "Tandon air menyelamatkan hari!").

3. **`dilemma_mati_listrik` (Mati Listrik Mendadak):**
   - **Tier ID:** `"perumahan_36"`
   - **Speaker ID:** `"ibu_sari"`
   - **Scenario:** Listrik padam dari gardu saat setrika dan magic com sedang menyala.
   - **Choice 0:** Tunggu & Kipas Manual (-10 Energi, +10 XP, Trust netral).
   - **Choice 1:** Panggil Tukang Listrik Keliling (-Rp 25.000, +15 XP, +5 Trust).
   - **Choice 2 (Requires `genset_mini`):** *"Nyalakan Aki/Genset Cadangan"* (+Rp 35.000 bonus majikan, +15 Trust, +25 XP, "Majikan takjub rumah tetap terang benderang!").

---

## 3. Invariants & Guard Rails (Stage 2 Hardened)

1. **Deterministic & Unresolved Dilemma Selection (`pick_for_tier`):**
   - `pick_for_tier(tier_id: String, save: Dictionary = {}) -> Dictionary` filters all dilemmas where `d["tier_id"] == tier_id`.
   - If `save` has `resolved_dilemmas`, prioritize candidates that are not yet resolved.
   - If all are resolved or multiple candidates match, pick deterministically based on `save.get("day", 1)` so runs are stable, reproducible, and never dead code.
2. **Stable Choice Indexing (No Array Desync):**
   - Dilemma choices remain a fixed array of 3 elements.
   - Counterplay options carry `"required_upgrade": "genset_mini"` (or corresponding upgrade ID).
   - If the player lacks the required upgrade, the button in `_open_dilemma_modal` is rendered disabled with `[Terkunci: Butuh Upgrade ...]`.
   - `resolve_choice()` verifies `required_upgrade` against `save["unlocked_kos_upgrades"]` to prevent spoofing.
3. **No Infinite Farming:**
   - High counterplay bonuses (+Rp 25.000 - 35.000) apply on `first_time`. Repeat resolutions grant a modest tip (+Rp 5.000) to keep economy inflation capped.
4. **Automatic Whitelisting:**
   - Adding upgrades to `Progression.KOS_UPGRADES` automatically passes `SaveStore.sanitize()` without modifying `save_store.gd`.
5. **Bilingual Parity:**
   - All upgrade names, prompts, choices, and outcomes have complete ID and EN entries.

---

## 4. Implementation Steps

1. **`godot/src/core/progression.gd`:**
   - Add `gembok_ganda`, `tandon_air`, `genset_mini` to `KOS_UPGRADES` with metadata `counter_event_id`.
   - Update `SaveStore.sanitize()` in `save_store.gd` to whitelist the new upgrades.
2. **`godot/src/core/household_dilemmas.gd`:**
   - Add `dilemma_mati_listrik`, `dilemma_air_mati`, `dilemma_kos_intruder` to `DILEMMAS`.
   - In `get_available_choices(dilemma_id: String, save: Dictionary) -> Array`, filter or flag choices requiring upgrades (`required_upgrade`).
   - In `resolve_choice()`, award counterplay rewards and record resolution.
3. **`godot/src/scenes/main_game.gd`:**
   - Dilemma modal renders counterplay choice with green styling and badge `[★ Solusi Upgrade: ...]`.
   - Shop modal renders counterplay badge on the item card (`[Menangkal: ...]`).
4. **TDD Coverage (`godot/tests/run_tests.gd` Section 58):**
   - Test upgrade definitions and counterplay mappings.
   - Test dilemma conditional choice availability based on owned upgrades.
   - Test resolution rewards.
5. **Full Verification:**
   - Stage 4 adversarial review, 11-suite offline QA, Web/APK export, Coolify deploy, and 12-suite live QA gate.
