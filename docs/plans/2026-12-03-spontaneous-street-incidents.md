# Round 23: Dimensi 5 — Spontaneous Street Incidents Architecture Plan

**Goal:** Implement Dimensi 5 (Spontaneous Street Incidents) discovered during forensic analysis of *Warung Life Simulator* (`kejadian.json`), bringing authentic Indonesian community life and emergent village events to *ART Simulator (Cozy Homekeeper)* with 100% clean-room design, strict TDD, and full bilingual parity.

---

## 1. Context & Baseline Findings
Forensic analysis of `kejadian.json` revealed daytime community events (`mati_listrik`, `rombongan`, `gajian`, `arisan`) with:
- Morning WhatsApp group telegraphs from RT leaders.
- Time-of-day trigger windows.
- Upgrade counterplay (genset, emergency lights).
- Interactive citizen choices (`tolong / tolak / tunda`).

In *ART Simulator*, we translate these into 4 rich, authentic Indonesian kampung incidents:
1. `pemadaman_pln` (Pemadaman Bergilir PLN & Lampu Darurat)
2. `kerja_bakti` (Kerja Bakti Bersihkan Selokan RT 04)
3. `gerobak_sayur` (Gerobak Sayur Keliling Kang Asep)
4. `arisan_pkk` (Arisan PKK & Rombongan Ibu-Ibu)

---

## 2. Architecture & Modules

### 2.1 Core Module: `godot/src/core/street_incidents.gd`
- `const INCIDENTS: Dictionary` with bilingual ID/EN metadata:
  - `id`: Unique identifier (`pemadaman_pln`, `kerja_bakti`, `gerobak_sayur`, `arisan_pkk`)
  - `name_id` / `name_en`
  - `wa_post`: Morning telegraph dict (`sender`, `text_id`, `text_en`)
  - `trigger_window`: `[start_minutes, end_minutes]` (e.g. `[540, 960]`)
  - `counterplay_upgrade`: `"genset_mini"` (from canonical `Progression.KOS_UPGRADES`)
  - `choices`: Available player responses:
    - `id`: `help`, `decline`, etc.
    - `label_id`, `label_en`
    - `energy_cost`: int
    - `mood_delta`: int
    - `reward_rp`: int
    - `affinity_npc`: String
    - `affinity_delta`: int
- `static func get_daily_incident(day: int, weather: String = "cerah") -> Dictionary`:
  - Deterministically selects incident based on `day % 4`, skipping if `day < 2`.
- `static func is_incident_active(inc: Dictionary, game_minutes: int, world_mode: String, current_day: int, last_incident_day: int) -> bool`:
  - Returns `false` if `world_mode != "street"`.
  - Returns `false` if `last_incident_day >= current_day` (ANTI-FARMING GUARD).
  - Returns `true` if `game_minutes >= inc.trigger_window[0]` and `game_minutes <= inc.trigger_window[1]`.
- `static func resolve_choice(save: Dictionary, incident_id: String, choice_id: String, current_day: int) -> Dictionary`:
  - Guards against duplicate same-day resolution: returns `{"ok": false, "reason": "already_resolved_today"}` if `int(save.get("last_incident_day", 0)) >= current_day`.
  - Guards against energy exhaustion: if `int(choice.get("energy_cost", 0)) > int(save.get("energy", 0))`, returns `{"ok": false, "reason": "low_energy"}`.
  - Checks counterplay upgrade (e.g. `genset_mini` prevents negative mood during `pemadaman_pln`).
  - Clamps `energy` to `[0, Progression.get_max_energy(save)]` and `mood` to `[0, 100]`.
  - Updates `last_incident_day = current_day`.
  - Records `"%d:%s" % [current_day, incident_id]` in `resolved_street_incidents`.

### 2.2 Save & Schema Lockstep (`save_store.gd` & `progression.gd`)
- Add `resolved_street_incidents: Array` and `last_incident_day: int` to `Progression.create_player_save()`.
- Add sanitization in `SaveStore.sanitize()`:
  - `last_incident_day = _safe_int(d.get("last_incident_day", 0), 0, 0)`
  - `resolved_street_incidents`: validates string elements, deduplicates, and caps at `size() <= 20`.

### 2.3 Scene Wiring (`main_game.gd`)
- Preload `StreetIncidents`.
- During `_enter_street_mode(from_mode)`:
  - Only triggers if `bool(_save.get("onboarding_done", false))` is true and `not _is_sleeping`.
  - Checks `StreetIncidents.is_incident_active()`.
  - If active and not yet resolved today, opens `_open_incident_modal()`.
- Implements `_open_incident_modal(incident: Dictionary)` with accessible buttons (>= 44px) and audio click feedback.

---

## 3. Test-Driven Development Plan (Section 65 in `tests/run_tests.gd`)
- Verify `INCIDENTS` registry contains all 4 incidents.
- Verify `get_daily_incident` deterministically yields valid incident for given day and weather.
- Verify `resolve_choice` correctly deducts energy/mood and awards balance/affinity.
- Verify counterplay upgrade prevents negative effects.
- Verify `SaveStore.sanitize` protects against malformed incident logs.

---

## 4. Verification Gate
- Godot TDD: 1775+ assertions pass.
- 12 QA Suites: 100% PASS with 0 violations.
- Dual-viewport capture verification.
