# Warung Life Simulator 1.2 — APK Teardown & Gap Analysis vs ART Simulator

> **Superseded baseline (27 December 2026):** This teardown covers Warung **1.2** and its gap-closure labels are not current proof against Warung **2.0**. Use the [28 December ART parity refresh](../audits/2026-12-28-flagship-parity-refresh/REPORT.md) for current ART counts and gaps; the [27 December quality audit](../audits/2026-12-27-quality-parity/REPORT.md) remains the independent Warung 2.0 baseline.

Date: 2026-11-30 · Analyst: Hermes (REA workflow) · Evidence root (local, NOT committed): `/home/ubuntu/uploads/warung/extract/warung_xapk/`

> Clean-room note: this document records *observations and mechanic patterns* only. No proprietary code, art, audio, story text, or data tables are vendored into this repo. Short quotes appear only as identifying evidence. Re-implementations must be original.

## 1. Identity & packaging (measured)

| Item | Value | Evidence |
|---|---|---|
| Package | `com.neopawstudio.warunglife` | `asset/manifest.json` |
| Version | 1.2 (code 49) | same |
| minSdk / targetSdk | 24 / 36 | same |
| XAPK splits | base + `assetPackInstallTime` (209 MB) + `config.arm64_v8a` (73 MB) + `config.en` + `config.mdpi` | same |
| Install size | ~296 MB (total_size 296,232,139) | same |
| Permissions | INTERNET, ACCESS_NETWORK_STATE, BILLING, AD_ID, WAKE_LOCK, RECEIVE_BOOT_COMPLETED, FOREGROUND_SERVICE, CHECK_LICENSE | same |
| Monetization/identity | Unity Ads, Google Play Billing, Google Sign-In addons | `addons/` + `editor_plugins/enabled` in `project.binary` |

## 2. Engine & architecture (measured)

- **Godot 4.x**, `rendering_method.mobile = gl_compatibility`, `import_etc2_astc`, Jolt physics, `canvas_items` stretch, autoload **GameState**, main scene `res://scenes/intro.tscn` (`asset/assets/project.binary`).
- Asset pack ships the **raw res:// tree** (not a sealed PCK): `.godot/imported/*` (472 unique assets), `scripts/**/*.gdc`, `data/*.json`, `scenes/*.tscn.remap`, `ui/tema.tres.remap`, `shader/*.gdshader`, `addons/`.
- Scripts are compiled **.gdc** (bytecode); strings inside are encoded/compressed → static decompile not attempted (would need the export key + GDRE on x86). Mechanics below are from **data tables + in-file design docs (`_keterangan`)** + scene/app/script names — all measured, not guessed.
- 132 scripts: gameplay (`game_state`, `layanan`, `layar_kerja`, `warung`, `pelanggan`, `jelajah`, `karakter3d`, `objek3d`), phone OS (`hp/*` 20 scripts), 13 minigames, meta (`login_harian`, `papan_peringkat`, `lencana_peringkat`, `kode_promo`, `bagikan`, `analitik`, `cek_versi`, `tanpa_iklan`, `iklan_unity`, `akun_*`), ambience (`hujan`, `banjir`, `tv_cuaca`, `kucing_hidup`), tutorial (`sorot_tutorial`, `jejak_tutorial`, `penunjuk`).

## 3. Content inventory (measured)

**Items — 37 SKUs** (`data/barang.json`): 34 physical (mie, telur, beras, galon, LPG, minyak, kopi, rokok-adjacent snacks…), 3–4 *service* SKUs (pulsa/e-wallet top-up, data 2/5/10 GB, token listrik). Each: `modal` (buy) vs `jual` (sell) — margins 15–40 % — plus `peluang` (demand weight), `jam_laris` (time-of-day demand spikes), `stok_awal`, and **pixel-level shelf slots** (`rak.baris`, 4-corner quads split into N slots) for the painted shop background.

**Upgrades — 12** (`data/upgrade.json`), effect vocabulary: `respon` (serve speed), `sabar`/`sabar_antre` (patience %), `maks_antre` (queue cap), `ramai` (crowd %), `malam` (15–17 rush), `banyak` (multi-item orders), `minuman` (drink demand), `tip`, `supplier` (buy price), `ulasan_baik` (review quality), `genset`/`cctv` (event counters), `kurir` (delivery). Each has purchase price, level gate, optional prerequisite, **daily upkeep cost**, and a 3D model placed by pixel coords with meters-per-100px scale.

**Shop levels — 10 + “Level 11 Coming Soon”** (`data/tugas.json`): gates on customers served / items sold / revenue, plus a rotating **quality challenge**: `beruntun` (N served in a row with no balk), `multi` (N orders with ≥2 item types), `laba_hari` (daily profit ≥ N), `minuman` (N drinks), `hari_sempurna` (close a day with 0 balk & ≥N served). Rewards + unlocks (items/upgrades) per level.

**Story — 10 chapters** (`data/cerita.json`): remittance spine — college registration fee → books → leaking roof → illness → laptop → community hut → tuition → son's first salary → father's health check → **buying the kiosk (Rp 30 M in 45 days)**. Weekly rent escalation 100k→500k with landlord messages written per level. Late remittance = +3 days & +10 % target penalty.

**NPCs**: 13 customer archetypes + clothing-color variants (`varian_npc.json` with shader-banded recolor), 14 named villagers with multi-line small talk keyed by time of day (`warga.json`), 34 non-random **story events** (`event.json`) with staged dialogs, choices (`tolong/tolak/tunda`), costs, consequences (`bintang`, `reputasi`, item/type unlocks), walks/transitions, and `janji` scheduling.

**World — 9 walkable areas** (`data/peta.json`): warung+masjid, masjid, rumah warga, kamar (2 variants), sawah, pasar, SD, pesantren. Each painted background has **4 states** (day / night / wet / night-wet) and is authored with polygons: `lantai` (walkable), `halangan` (blocked), `penutup` (occluder drawn over the player), NPC patrol paths, door hotspots, area edges with signposts, road lanes with fading/fog for angkot traffic.

**Mini-games — 13**: `adu_laris` (sales race), `bersih` (cleaning), `bungkus` (packing), `cocok` (matching), `kembalian` (change-making), `langganan` (subscriber service), `mancing` (fishing, rarity table + legendary 0.6 %), `ojek` (ride-hailing fares), `panen` (harvest), `petik` (fruit trees with regrow timers ±15 %), `qris` (QR payments), `tata` (shelf arranging), `tumpuk` (stacking).

**Phone OS — 19 apps**: Belanja (supplier shop), Buku Kas (debt book), Harga (price manager), Kalender, Kalkulator, Kontak, M-Banking (remit to son), Misi, Ojek, Panduan, Papan (leaderboard), Peta, Tas (inventory), Ulasan (reviews), Upgrade, Wasap (chat incl. RT group announcements), Wishlist (decor/motor), plus HP shell UI, notifications, cart icon, affinity bar.

**Audio — 25 tracks/sfx**: 7 music cues (latar 1–4, malam, menu, pamit), ambience siang/malam, takbiran, animal/vehicle/weather sfx (ayam berkokok, klakson, motor lewat, petir ×3, hujan, tabrakan, ambulans, kucing meong ×3). **Video**: intro_warung.ogv, logo_studio.ogv.

**Monetization/meta**: rewarded ads + remove-ads IAP, Google login + cloud-link prompts, daily login streak, leaderboard, badges, promo codes, share cards, analytics, force-update check, FPS monitor.

## 4. Mechanic map (how the loop actually works)

1. **Open shop** → customers spawn per demand weights, time-of-day and `ramai` modifiers; each has patience, queue slot, preference table (`suka` multipliers per item type, `tidak_boleh_beli`).
2. **Serve** — pick items from shelves (pixel hotspots on the painted BG), compute change (minigames `kembalian`/`qris` add tactile skill), tips scale with trust/reviews.
3. **Restock** via Belanja app (supplier lead time via `kurir`, supplier discount upgrade), shelves visually empty as stock drains (`rak` slot states, `penuh_pada`).
4. **Random daytime events** (power cut, work-party crowd, thug extortion, bulk order, payday surge) — each with a **counterplay upgrade** (genset, cctv) turning them into purchase motivation; **night theft** checked at open; **flood** event; **rain** changes backgrounds, demand, and ojek fares (+25 %, slippery).
5. **Evening side loops** — ojek ride orders (fares + tips, rain modifier, energy cost), fishing/fruit-picking at sawah for resale at pasar → antidote to dead hours.
6. **Day ends** → daily costs (listrik, bensin, sewa gudang) + weekly flat rent; sleep to advance; rent escalation messages from landlord.
7. **Story beats** — son's remittance chapters gate levels; warga quests (34) give stars/reputation/unlocks; morning RT WhatsApp-group announcements foreshadow events.
8. **Progression** — level task checklist (volume + quality challenge) → rewards/unlocks; reputation raises crowd density (not a level gate).

## 5. Gap analysis vs ART Simulator (`art-simulator`)

### 5.1 What they do better (adopt these *patterns*, original content)

| # | Their strength | Our current state | Recommendation & Status |
|---|---|---|---|
| G1 | 13 tactile mini-games inside core loop (change-making, packing, stacking…) | Chore = hold ring → progress bar | **CLOSED (Round 14)**: 3 tactile mini-loop archetypes (sweep rhythm, scrub/sizzle meter, crease alignment) with hit feedback. |
| G2 | Customer sim: patience, queue, preferences, reviews→reputation→crowds | Majikan trust/mood + timed calls (simpler) | **CLOSED (Round 19)**: Majikan preference tags & weekly review report cards. |
| G3 | Event + counterplay economy (outage↔genset, thugs↔CCTV) | Household dilemmas + jemuran (no purchasable counters) | **CLOSED (Round 16)**: Direct counterplay upgrades (Gembok Ganda, Tandon Air, Genset Mini). |
| G4 | 34 staged warga quests with choices, costs, consequences | 4 wishlist dreams + clue collectibles | **CLOSED (Round 18)**: 4 staged neighbor quest arcs (Pak RT, Bu Melati, Bang Ojek, Pak Budi) 12 stages total. |
| G5 | Diegetic RT WhatsApp-group feed foreshadowing events | Phone chat is 1:1 only | **CLOSED (Round 17)**: Tab "Grup RT 04" dengan rolling 7-day banter feed, event telegraph, dan quick replies. |
| G6 | 4 background states (day/night/wet/night-wet) after rain | 4 phase lighting on 3D | **CLOSED (Round 20)**: Wet-ground sheen & elliptical puddle reflections in street mode during/after rain. |
| G7 | Level gates = task checklist + rotating **quality challenge** (streak/multi/daily-profit/perfect-day) | Level gates = XP only | **CLOSED (Round 15)**: Quality-challenge progression gates (5-star streak, perfect shift, tabungan, mini-loop mastery). |
| G8 | 19-app phone OS (calendar, leaderboard, reviews, calculator, contacts) | 10 apps | **CLOSED (Round 19)**: 13-app Phone OS (ditambahkan Kalender, Ulasan Majikan, dan Papan Peringkat). |
| G9 | Leaderboard + share card + promo codes + daily streak UI | Retention missions/streak logic exists; no leaderboard/share/promo | **CLOSED (Round 19 & 20)**: Papan Peringkat RT 04 + Generator Kartu Warga Teladan RT 04 dengan export PNG browser download. |
| G10 | 5,612 EN strings — full EN parity by data, not gate | LQA gate enforces ID/EN presence | **CLOSED**: Paritas 100% ID/EN di seluruh dialog, UI, app HP, dan modul core. |
| G11 | Morning announcements + staged world events give the village a pulse | Street patrols/traffic exist; no narrative pulse | **CLOSED (Round 18)**: Top-center ticker warta kampung "Warta RT 04" hangat di mode jalanan. |

### 5.2 Where we are stronger (keep, don't regress)

| # | Our advantage | Evidence |
|---|---|---|
| O1 | True 3D diorama rooms with baked lightmaps (higher visual ceiling than painted 2.5D) | `kos_room.glb` + 10 lightmaps, `scene_visuals.gd` |
| O2 | Procedural audio synth (no shipped music files) | `audio_synth.gd`, 17 WAV streams in APK 126 MB vs 296 MB theirs |
| O3 | Automated 12-suite QA gate (perf, assets/PCK, UI 4-viewports, WCAG, LQA, economy Monte-Carlo, fuzz, E2E, pixel audit, live web) | `scripts/qa_gate.py` etc. — no equivalent seen in their build |
| O4 | Faith-aware life rhythm (prayer windows, fasting season) | `life_rhythm.gd` |
| O5 | Clean export hygiene (no dev files, no iOS frameworks in asset pack) | their asset pack ships `alat_claude/`, `_cl_`, `rekam/`, `ios/plugins/**` |
| O6 | Onboarding/Guide craft (Variant A passbook, WCAG-checked) | `main_game.gd` R12/R13 |
| O7 | Smaller install & wire size; strict `.pck` leak audit | 126 MB APK; `qa_assets_audit.py` |

### 5.3 Ship-hygiene findings on their build (avoid these)

- Dev leftovers inside the shipped asset pack: `alat_claude/laporan-warung-life/hooks/hooks.json`, `_cl_` (CLI args blob), `rekam/` scratch script, entire `ios/plugins/**` (Unity Ads xcframework) in the **Android** asset pack. That is ~9 MB of noise and a leak of internal tooling names.
- 296 MB install for a 2.5D game — heavy; driven by 209 MB asset pack (uncompressed backgrounds ×4 states, 23 Meshy GLBs, 25 audio).
- Scripts are encrypted-ish `.gdc` but everything else (data, design docs) ships in clear → their own `_keterangan` docs give away all balance numbers to any competitor. We should keep design docs **out** of the export (we already exclude `docs/`, `tests/`).

## 6. Concrete backlog candidates for ART Simulator (original designs)

1. **Chore mini-loops (G1)** — 3 minigames: sweep rhythm, dish stack, iron streak; wired into `chore_engine` as skill checks with mood/energy modifiers.
2. **Quality-challenge promotions (G7)** — extend `career_tiers` with checklist tasks per tier.
3. **Event counterplay (G3)** — each `household_dilemmas` event gains a purchasable kos-upgrade counter (e.g., water tank ↔ dry season, backup lamp ↔ blackout).
4. **Neighbor story arcs (G4)** — 6 arcs × 3 stages with `tolong/tolak` consequences and unlocks, reusing `npc_roster` + `wishlist_story` dialog machinery.
5. **RT group feed (G5)** — a scrollable group chat in phone OS with scheduled posts keyed to events/time.
6. **Review card + leaderboard + share (G9)** — weekly review modal, opt-in leaderboard, share screenshot card.
7. **Wet-ground juice (G6)** — post-rain sheen/puddle decals + demand modifiers.

## 7. Limits & next steps

- `.gdc` decompilation not performed (needs x86 GDRE + export key). If precise serve-loop math is needed (patience curves, spawn rates), next step is **runtime observation** (emulator + Frida/REA runtime tools) — requires running the APK, which needs explicit authorization.
- Raw extraction retained at `/home/ubuntu/uploads/warung/` (outside repo). Nothing from it is copied into `art-simulator`.
