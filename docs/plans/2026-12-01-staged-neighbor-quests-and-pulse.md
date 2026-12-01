# Round 18 — Staged Neighbor Quests (Gap G4) & Village Pulse Ticker (Gap G11)

**Goal:** Implement multi-stage neighbor quest arcs with choices, costs, and reputation rewards (G4), alongside an ambient morning village announcement ticker on the street (G11), giving the neighborhood a living pulse.

---

## 1. Context & Baseline
- **Gap G4 (Staged Warga Quests):** NPCs currently have fixed one-liner reactions. Warung Life featured 34 staged warga events with choices (`tolong/tolak`), costs, and consequences. We introduce 4 multi-stage quest arcs (Pak RT, Bu Tini, Bang Ojek, Pak Budi) totaling 12 discrete quest stages.
- **Gap G11 (Village Pulse Ticker):** In street mode, an ambient morning ticker ("Warta Warga RT 04") displays rotating announcements, giving the village square a tangible daily rhythm.

---

## 2. Design Specification

### 2.1 Core Module: `godot/src/core/neighbor_quests.gd`
- **Arc 1 (Pak RT — `pak_rt` di Gang Kos):**
  - Stage 1: `quest_rt_data` — Data kependudukan anak kos baru (-5 Energi, +20 XP, +8 Mood).
  - Stage 2: `quest_rt_pos` — Bantu rapikan papan pos ronda (-8 Energi, +30 XP, +Rp 20.000).
  - Stage 3: `quest_rt_kebersihan` — Koordinator bersih gang RT (-10 Energi, +50 XP, gelar "Warga Teladan RT 04").
- **Arc 2 (Ibu Melati — `ibu_melati` di Gang Kos):**
  - Stage 1: `quest_melati_tanaman` — Bantu siram tanaman hias teras (-5 Energi, +20 XP, +10 Mood).
  - Stage 2: `quest_melati_kunci` — Cek gembok gerbang cadangan (-5 Energi, +25 XP, +Rp 15.000).
  - Stage 3: `quest_melati_syukuran` — Bantu rapikan hidangan syukuran kos (-10 Energi, +40 XP, bekal makan siang gratis).
- **Arc 3 (Bang Ojek — `bang_ojek` di Perumahan 36):**
  - Stage 1: `quest_ojek_helm` — Pinjam lap pembersih helm (+15 XP, +5 Mood).
  - Stage 2: `quest_ojek_paket` — Bantu terima paket titipan tetangga (-5 Energi, +25 XP, +Rp 15.000).
  - Stage 3: `quest_ojek_langganan` — Langganan antar shift hemat (+35 XP, +15 Mood).
- **Arc 4 (Pak Budi — `pak_budi` di Perumahan 36):**
  - Stage 1: `quest_budi_batik` — Setrika darurat baju dinas rapat (-6 Energi, +25 XP, +Rp 20.000).
  - Stage 2: `quest_budi_kado` — Bungkus kado ulang tahun istri (+20 XP, +10 Mood).
  - Stage 3: `quest_budi_rekomendasi` — Surat rekomendasi kerja klaster (+50 XP, +15 Trust awal di Perumahan 36).

### 2.2 Street NPC Interaction & Dialog Modal:
- Interacting with an NPC with an active quest opens `_open_neighbor_quest_modal(quest_data)`.
- **Smoke Mode Guard:** In `_smoke_mode` or automated test capture, fallback immediately to standard non-blocking dialogue toast to prevent halting automated test bots.
- **Energy Exhaustion Guard:** If `save.energy < cost`, the action button is disabled with `[Energi Kurang: Butuh %d]`.
- Two choices: `[Tolong Sekarang]` and `[Nanti Saja]`.

### 2.3 Village Pulse Ticker in Street Mode (Gap G11):
- `_street_ticker_panel` is placed within `_tc_center` (bounded by `Atmosphere.compute_top_center_bounds`), guaranteeing zero collision with top-left clock/money and top-right dock buttons on both landscape and mobile 390×844 portrait.

---

## 3. Invariants & Guard Rails (Stage 2 Hardened)

1. **Save Schema Safety:**
   - Whitelist in `Progression.create_player_save()` and `SaveStore.sanitize()`:
     - `"completed_neighbor_quests": []`
     - `"neighbor_quest_dates": {}` (stores `{npc_id: day}` to enforce max 1 quest per NPC per day).
2. **Canonical Street NPCs Only:**
   - Strictly references `pak_rt`, `ibu_melati`, `bang_ojek`, and `pak_budi` which exist in `npc_roster.gd`.
3. **Automated QA & Fuzzing Safety:**
   - Quests are optional side content. In `_smoke_mode`, NPC interaction remains non-blocking.
4. **Bilingual Parity:**
   - 100% ID and EN text for all 12 quest stages and ticker headlines.

---

## 4. Implementation Steps

1. **`godot/src/core/neighbor_quests.gd`:**
   - Author quest definitions, prerequisites, outcomes, and ticker headlines.
   - Implement `get_active_quest_for_npc(npc_id: String, save: Dictionary) -> Dictionary`.
   - Implement `resolve_quest(save: Dictionary, quest_id: String, choice_idx: int) -> Dictionary`.
   - Implement `get_village_ticker_headline(day: int, locale: String) -> String`.
2. **`godot/src/core/progression.gd` & `godot/src/core/save_store.gd`:**
   - Add `"completed_neighbor_quests": []` to save schema and sanitize whitelist.
3. **`godot/src/scenes/main_game.gd`:**
   - Add street ticker panel `_street_ticker_panel` shown during `_enter_street_mode()`.
   - Wire NPC interaction on street to open quest modal when an active quest is available.
4. **TDD Coverage (`godot/tests/run_tests.gd` Section 60):**
   - Test quest retrieval and sequential progression.
   - Test resolve quest rewards and save state.
   - Test ticker headline rotation.
5. **Verification:**
   - Stage 2 plan review, Stage 4 code review, 11-suite offline QA, Web/APK export, Coolify deploy, 12-suite live QA gate.
