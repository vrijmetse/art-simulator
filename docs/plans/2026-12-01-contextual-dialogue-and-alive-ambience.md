# Round 21 — Contextual NPC Dialogue (Day/Night/Rain) & Alive Village Soundscape

**Goal:** Elevate immersion to world-class benchmark by adopting two key systemic dimensions discovered from forensic APK analysis:
1. **Contextual Street NPC Dialogue (Dimension 1):** Dynamic dialogue branching based on Time of Day (`pagi`, `siang`, `sore`, `malam`) and Weather (`hujan`/wet pavement), with 100% ID/EN bilingual parity.
2. **Alive Ambience Soundscape (Dimension 3):** Procedural wet squelch footsteps during/after rain, dawn rooster crowing at daybreak, and stray village cat meows in alleyways.

---

## 1. Context & Baseline
- **Teardown Finding 1 (`warga.json`):** Warung Life has rich contextual dialogue buckets per character (`pagi`, `siang`, `sore`, `malam`, `obrolan_hujan`). Currently, ART Simulator street NPC greetings in `neighborhood.gd` are static single lines per character.
- **Teardown Finding 3 (`assets/suara/`):** Warung Life uses soundscape cues including `ayam_berkokok` (rooster at dawn), `neo_meong` (village cat in alleys), and `langkah_basah` (wet footsteps on rain puddles). Currently, ART Simulator uses dry footsteps everywhere and has no dawn or animal ambient cues.

---

## 2. Design Specification

### 2.1 Contextual Street Dialogue in `godot/src/core/neighborhood.gd`:
- Add `CONTEXTUAL_DIALOGUES` keyed by NPC ID (`pak_rt`, `ibu_melati`, `mbak_dewi`, `pak_agus`, `anak_sekolah`, `bang_ojek`, `pak_budi`, `ibu_sari`, `kakak_maya`):
  - `hujan`: Contextual comments on rain, wet streets, puddle splashes, umbrellas, and warm tea.
  - `pagi` (game minutes 270..600 / 04:30 - 10:00): Morning greetings, breakfast, morning commute.
  - `siang` (game minutes 600..900 / 10:00 - 15:00): Midday heat, cold tea, lunch, hard work.
  - `sore` (game minutes 900..1110 / 15:00 - 18:30): Afternoon cool down, kids playing, maghrib prep.
  - `malam` (game minutes 1110..1440 / 18:30 - 24:00): Guard post, night breeze, rest.
- Method: `get_contextual_dialogue(npc_id: String, game_minutes: int, weather: String, locale: String) -> String`
  - Priority: If `weather == "hujan"`, pick from `hujan` pool; else pick from time-of-day bucket.
  - Fallback: Returns character's standard friendly line if bucket missing.
- Update `claim_tip(state: Dictionary, npc_id: String, date_key: String, game_minutes: int = 480, weather: String = "cerah", locale: String = "id") -> Dictionary`:
  - Retains full backward compatibility with default arguments!

### 2.2 Alive Ambience Soundscape in `godot/src/core/audio_synth.gd` & `main_game.gd`:
- In `audio_synth.gd`:
  - `make_wet_footstep()`: Synthesizes a wet squelch footstep (low-pass thud + high-frequency splash resonance, ~0.12s, 16-bit PCM).
  - `make_rooster_crow()`: Synthesizes a resonant "kukuruyuk~" crow (~0.95s, 16-bit PCM).
  - `make_cat_meow()`: Synthesizes a soft, expressive cat meow formant sweep (~0.45s, 16-bit PCM).
- In `main_game.gd`:
  - All streams pre-synthesized in `_ready()` and cached as `_wav_step_wet`, `_wav_rooster`, `_wav_cat`.
  - Footsteps: When `_world_mode == "street"` and (`_cur_weather == "hujan"` or `_wet_ground_timer > 0.0`), re-bind `_step_player.stream = _wav_step_wet` only when different.
  - Dawn rooster: Played via `_play_sfx(_wav_rooster)` at the end of `_perform_sleep_recharge()`.
  - Alley cat meow: Played via `_play_sfx(_wav_cat)` every 45-75s in street mode.
  - In `_talk_to_street_npc(npc)`: Use `Neighborhood.get_contextual_dialogue(...)` for both first tip claim and repeat chats on same day.

---

## 3. Invariants & Guard Rails (Stage 2 Hardened)

1. **Backward Compatibility:**
   - `claim_tip` default parameters prevent breaking callers in tests and PoC scenes.
2. **Audio Safety & Autoplay:**
   - All sounds routed through `_play_sfx()` (respecting `_muted`, `_smoke_mode`, `_audio_unlocked`).
3. **Deterministic & QA-Safe:**
   - Non-blocking audio playback, zero stalls in smoke/fuzz/E2E suites.
4. **Bilingual Parity:**
   - 100% ID and EN strings for all contextual dialogue variants across all 4 time slots + rain.

---

## 4. Implementation Steps

1. **`godot/src/core/neighborhood.gd`:**
   - Add contextual dialogue tables for all street NPCs and `get_contextual_dialogue()`.
2. **`godot/src/core/audio_synth.gd`:**
   - Implement `make_wet_footstep()`, `make_rooster_crow()`, `make_cat_meow()`.
3. **`godot/src/scenes/main_game.gd`:**
   - Hook wet footsteps, rooster dawn call, and cat ambient in street mode.
   - Pass `game_minutes` and `_cur_weather` to `Neighborhood.claim_tip()`.
4. **TDD Coverage (`godot/tests/run_tests.gd` Section 63):**
   - Test contextual dialogue resolution across all 4 time buckets and rain.
   - Test audio generators non-null, valid sample count, and format.
5. **Verification:**
   - Stage 2 plan review, Stage 4 code review, 11-suite offline QA, Web/APK export, Coolify deploy, 12-suite live QA gate.
