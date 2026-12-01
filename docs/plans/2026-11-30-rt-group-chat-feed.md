# Round 17 — RT Group Chat & Daily Neighborhood Feed (Gap G5)

**Goal:** Transform the Phone Chat app from a static button menu into an authentic, lively WhatsApp-style community chat feed ("Grup Warga RT 04") featuring daily announcements from Pak RT, neighbor banter, and event telegraphs, alongside 1-on-1 chats.

---

## 1. Context & Baseline
- **Current State:** The Chat app (`_phone_os_app == "chat"`) in `main_game.gd` only has 3 generic buttons: Answer Call, Play Mini-Game, Call Partner.
- **Gap G5 Insight (from Warung Life teardown):** A diegetic RT WhatsApp-group feed breathes life into the world, grounds the player in an Indonesian kampung/neighborhood, and naturally foreshadows daily events (weather, water schedules, shift perks).
- **ART Simulator Identity:** Sari is an active part of the RT 04 community. Neighbors talk about daily life, express gratitude for her cleaning, complain about stray cats, and announce gotong royong.

---

## 2. Design Specification

### 2.1 Core Module: `godot/src/core/rt_chat_feed.gd`
A pure RefCounted data provider with:
- `const GROUP_NAME := "Grup Warga RT 04 / RW 02"`
- `const GROUP_MEMBERS := ["Pak RT Hendra", "Ibu Kos Melati", "Ibu Tini Warung", "Bang Ojek", "Pak Budi", "Mbak Sari"]`
- `get_daily_feed(day: int, tier_id: String, locale: String) -> Array[Dictionary]`:
  Each message entry has:
  - `sender_id`: String (e.g. `pak_rt`, `ibu_melati`, `ibu_tini`, `bang_ojek`, `pak_budi`)
  - `sender_name`: String
  - `time`: String (e.g. `"06:45"`, `"07:15"`)
  - `text`: String (authentic Indonesian neighborhood talk / bilingual English equivalent)
  - `avatar_icon`: String (maps to existing `portrait_*` in `Portraits`)
  - `badge`: String (`"Ketua RT"`, `"Warga"`, `"Induk Kos"`)

### 2.2 Interactive Quick Reaction & Mobile Safety
- Player can tap a quick reaction bubble: `[👍 "Siap Pak RT!"]` or `[🙏 "Terima kasih infonya Bu!"]`.
- Reaction adds the player's bubble into the feed, awards `+6 Mood`, and marks `save["rt_chat_reacted_day"] = current_day`.
- All bubbles use `autowrap_mode = TextServer.AUTOWRAP_WORD_SMART` and `size_flags_horizontal = Control.SIZE_EXPAND_FILL`.
- Quick-reply buttons are stacked vertically in a `VBoxContainer` to prevent horizontal clipping on 390×844 portrait.

---

## 3. Invariants & Guard Rails (Stage 2 Hardened)

1. **Deterministic & Save-Safe:**
   - Messages are generated purely from day/tier parameters.
   - `save` schema updated in both `Progression.create_player_save()` and `SaveStore.sanitize()` with `"rt_chat_reacted_day": 0`.
   - Infinite mood farming is blocked: `+6 Mood` can only be claimed once per day (`day > save.get("rt_chat_reacted_day", 0)`).
2. **Standardized Pure API (`rt_chat_feed.gd`):**
   - Canonical method: `get_daily_feed(day: int, tier_id: String, locale: String) -> Array`.
   - Canonical method: `get_quick_replies(day: int, locale: String) -> Array`.
3. **Automated QA & Fuzzing Immunity:**
   - Control nodes use standard Godot `ScrollContainer` with `SCROLL_MODE_DISABLED` on horizontal axis.
   - All avatars (`pak_rt`, `ibu_melati`, `ibu_tini`, `bang_ojek`, `pak_budi`) map 1:1 to `ArtPortraits.CHARACTER_STYLES`.
4. **Bilingual Parity:**
   - All chat messages and reactions have 100% ID and EN variants.

---

## 4. Implementation Steps

1. **`godot/src/core/rt_chat_feed.gd`:**
   - Define daily schedule of 14+ unique kampung messages rotating across days 1–14+.
   - Implement `get_daily_feed(day: int, tier_id: String, locale: String) -> Array`.
   - Implement `get_quick_replies(day: int, locale: String) -> Array`.
2. **`godot/src/core/progression.gd` & `godot/src/core/save_store.gd`:**
   - Add `"rt_chat_reacted_day": 0` to `create_player_save()` and whitelist in `SaveStore.sanitize()`.
3. **`godot/src/scenes/main_game.gd`:**
   - Rebuild `_phone_os_app == "chat"` with tab toggle (`[Grup RT 04]` / `[Pribadi]`).
   - Render WhatsApp-style message bubbles with profile pictures and sender badges.
   - Wire quick reply button to add player message and grant mood bonus.
4. **TDD Coverage (`godot/tests/run_tests.gd` Section 59):**
   - Test feed retrieval across different days and locales.
   - Test member avatars and message shapes.
   - Test quick reply reaction state.
5. **Verification:**
   - Stage 4 code review, 11-suite offline QA, Web/APK export, Coolify deploy, 12-suite live QA gate.
