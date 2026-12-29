# Warung Life Simulator 2.0 — Reverse Engineering Report

**Target:** `Warung+Life+Simulator_2.0_APKPure.xapk`  
**Package:** `com.neopawstudio.warunglife` · version `2.0` (code `68`)  
**Analysis date:** 27 December 2026 (Asia/Jakarta)  
**Method:** REA skill (`morluto/rea`, `reverse-engineer-anything` v64) with REA CLI 7.2.0, followed by GDRE 2.7.4 for the Godot layer. Static analysis only: the game was never launched and no backend or URL in the game was contacted.

Source references such as `scripts/game_state.gd:39` are relative to the recovered script tree at [`../.rea-warung-life/recovered-scripts/`](../.rea-warung-life/recovered-scripts/scripts/game_state.gd). Evidence bundles are in [`../.rea-warung-life/evidence/`](../.rea-warung-life/evidence/assetpack-complete.bundle.json).

---

## 1. Executive summary

- The game is a **Godot 4.7.2.stable.official** mobile game, not Unity. It is distributed as an XAPK with a base APK plus four split APKs and an **armeabi-v7a (32-bit) only** native library split.
- Almost all gameplay is in **191 compiled GDScript files (95,275 decompiled lines)** plus **17 JSON data tables**. The Android shell adds Godot's runtime, Unity Ads/Coherence, Google Play Billing, Play Integrity and custom Google-login/reminder plugins.
- It is a single-player Indonesian village shop life/economy sim. The core loop is a timed shop day with dynamic customer orders, pricing/stock decisions, daily costs, weekly kiosk rent, 10 progression levels, 12 upgrades, 10 main-story chapters, 52 resident-event scenarios, 21 phone apps, exploration and 20 playable minigame entry scripts.
- The two difficulty modes differ substantially in customer patience, spawn rate, queue capacity and order size. The economy starts at **Rp630,000** cash with eight unlocked goods; Casual loses after 3 consecutive negative-cash closes, Hard after 1.
- Online features use a **Supabase** project: account auth/linking, cloud save, leaderboards, asynchronous friend chat/duels, work-score boards and analytics. Play Integrity and HMAC-signed requests are used as anti-cheat signals.
- Monetization is **Unity Ads** (rewarded/interstitial) plus **five in-app products**: permanent ad removal and four tip-jar tiers. Rewarded ads materially accelerate progression (energy, extra work pay, upgrade discounts of 10% per view, minimum price factor 40%).
- A full Godot project was recovered: **5,641 files / 570 MB**, including 191 decompiled scripts, 1,418 converted resources, 9 scenes, 57 GLB models, 5 glTF models, 97 OGG and 27 WAV audio files. **357 resource conversions are flagged lossy**; this is a static reconstruction, not a runtime-verified executable.

### Deliverables

| Deliverable | Location |
|---|---|
| This report | [`REPORT.md`](REPORT.md) |
| Full recovered Godot project | [`project.godot`](../.rea-warung-life/recovered-project/project.godot) in `recovered-project/` |
| Recovered GDScript only | [`game_state.gd`](../.rea-warung-life/recovered-scripts/scripts/game_state.gd) in `recovered-scripts/` |
| Extracted Android splits and REA evidence | [`evidence/`](../.rea-warung-life/evidence/assetpack-complete.bundle.json) and `xapk/` under `.rea-warung-life/` |
| REA Evidence, GDRE logs, tooling | `.rea-warung-life/evidence/` and `.rea-warung-life/tools/gdre/` |

---

## 2. Evidence and artifact verification

### 2.1 REA Evidence ledger

REA CLI 7.2.0 was run from `/tmp` (outside the target project) with the skill's `inspect-artifact`, `extract-artifact` and `inspect-apk-signature` workflows. Archive coverage is reported as complete-within-view; ZIP inventories cover central-directory entries only.

| Check | REA Evidence ID | Result |
|---|---|---|
| XAPK container inventory | `ev_bcd4845e331a6efbe2673194036778548e0541ac72f0298092ddd467a6e5f82d` | 23/23 retained nodes; subject SHA-256 `8adbe4b8…` |
| Base APK archive inventory | `ev_413b21774655e92bf7dbb1a3ebc39e5cb2ce18a18ac0b39f8f4dc784cd5394db` | 575/575 nodes |
| Asset-pack archive inventory | `ev_17ba48e0492ea975809aa9fc53df503542263361b8ff4fe15f2c7c5807e54ae0` | 8,962/8,962 nodes |
| Asset-pack extraction | `ev_f042f5d05e021cbeb88ef2fed264bfc9bcc38d4bc6e34245d53af564627ee3ef` | success; regular files materialized |
| Base APK signature | `ev_21e72ac4ff360ffe64614a6eb09d2b523a88c9ffafd3fc3cd770842fb7c40882` | v2 and v3 present, v1 absent; APK digest matches |

Complete bundles: [`xapk-complete.bundle.json`](../.rea-warung-life/evidence/xapk-complete.bundle.json), [`base-complete.bundle.json`](../.rea-warung-life/evidence/base-complete.bundle.json), [`assetpack-complete.bundle.json`](../.rea-warung-life/evidence/assetpack-complete.bundle.json), and [`assetpack-extraction.bundle.json`](../.rea-warung-life/evidence/assetpack-extraction.bundle.json).

REA's `inspect-android-package` operation was attempted and returned `capability_unavailable`: `REA_JADX_MCP_JAR is not set`. JADX was not installed, so Java/Kotlin method bodies were **not** decompiled. This is recorded in [`android-base.json`](../.rea-warung-life/evidence/android-base.json). Manifest facts below come from supplemental Android SDK tools (`aapt2` 36.0.0 and `dexdump` 36.0.0), not REA Android Evidence.

### 2.2 Cryptographic identity

| Component | Bytes | SHA-256 |
|---|---:|---|
| Supplied XAPK | 324,466,048 | `8adbe4b851bcdaa5cdcf56a6988e9f5a8c93fb3a6b730eae22464d7631d52a89` |
| Base APK | 14,185,254 | `2e4ed8f1359eb1c0e1e1eb26232c7f37b0aaaca650bd14fdf87c5c325559c200` |
| `assetPackInstallTime.apk` | 233,749,646 | `1eb4388e8a98aac21bbd2451b598fbf69d84c394be4b675efb158f17d0defcfe` |
| `config.armeabi_v7a.apk` | 76,333,652 | `7d080d7d19bf87d9cd47d69692c59217f28647b282d77f7445e4764aa49f7727` |
| `config.en.apk` | 49,561 | `e082fa400bdeabf299359b327ecedd41c12a2c06c7ee86951b161625688529c6` |
| `config.mdpi.apk` | 54,948 | `8932d3acba5cecf5d86106d22b0739cd5f0c9ce3c4848b18481a7f8138faa495` |

The base APK has valid **v2 and v3** signatures and no v1 signature. The v2/v3 signer certificate has SHA-256 fingerprint `1b43a19a74aafa9326fe0e579844cceb23c3ae50cf1b058e8bc21e879a9cb15a` and subject/issuer `C=US, ST=California, L=Mountain View, O=Google Inc., OU=Android, CN=Android`, valid 2026-10-30 to 2056-10-30. This is an XAPK redistribution signature; the report does not claim it is the developer's upload key.

### 2.3 Container facts

`manifest.json` reports package `com.neopawstudio.warunglife`, version 2.0 (code 68), app name **Warung Life Simulator**, min SDK 24, target/compile SDK 36. The XAPK has 7 entries: base APK, asset pack, ABI split, `config.en`, `config.mdpi`, icon and manifest. Permissions are network access, notifications, boot-completed, billing, advertising ID, ad-services topics/attribution, wake lock, foreground service, a dynamic receiver permission, and Play license checking.

The ABI split contains `libgodot_android.so`, `libunitycoherencenative.so`, and `libc++_shared.so` for `armeabi-v7a`. The base APK's DEX inventory has 12,374 class descriptors, including 224 `org.godotengine.*`, 2,066 `com.unity3d.*`, 295 `com.android.billingclient.*`, 157 `com.google.android.play.*` and custom `com.neopawstudio.{googlelogin,pengingat,playintegrity,unityads}` plugin classes.

---

## 3. Runtime and recovered project architecture

### 3.1 Project facts

`libgodot_android.so` contains the version string **`Godot Engine v4.7.2.stable.official`**. The exported project settings use `config/features=PackedStringArray("4.7", "Mobile")`, viewport 1280×720, stretch mode `canvas_items`, aspect `expand`, landscape sensor orientation, mobile renderer with GL compatibility on mobile, and Jolt Physics for 3D.

- Main scene: `res://scenes/intro.tscn`.
- Autoload: `GameState` (resolved from UID `uid://dir3mnstsdles`), pointing at `scripts/game_state.gd`.
- Top-level scenes recovered: `intro`, `main_menu`, `pilih_penjaga`, `warung`, `jelajah`, `pengaturan`, `placeholder`; two upgrade scenes (`kentongan`, `sajadah`).
- Android plugins enabled: GodotGooglePlayBilling, GodotUnityAds, GodotGoogleLogin, GodotPlayIntegrity, GodotPengingat.

### 3.2 Architecture

```text
Android shell (GodotActivity + ad/billing/login/integrity/reminder plugins)
        │
Godot 4.7.2 project
        │
        ├── Autoload GameState (16,476 lines) ── economy, time, save/load, story,
        │                                         social state, upgrades, audio, events
        ├── warung.tscn + warung.gd (5,843) ──── shop hub, racks, HUD, events, minigames
        ├── layanan.gd (4,008) ───────────────── customers, queue, service, cashier flow
        ├── jelajah.tscn + jelajah.gd (8,902) ── 15-area walkable village map
        ├── scripts/hp/ ──────────────────────── phone shell + 21 app entries
        ├── scripts/minigame/ ───────────────── 22 mg_*.gd scripts / 20 playable entries
        ├── 17 JSON tables in data/ ─────────── goods, story, events, NPCs, map, upgrades…
        └── assets/ ─────────────────────────── images, textures, models, audio, 2D/3D art
```

`GameState` is deliberately monolithic: it is not just a save object but also the economy engine, customer-order generator, story controller, audio manager and persistence layer. `warung.gd` and `layanan.gd` split presentation/customer handling from that state, while `jelajah.gd` implements the free-roaming village hub, NPC interaction and side activities.

### 3.3 Recovered content inventory

| Category | Count / result |
|---|---|
| Compiled scripts decompiled | 191 / 191, failure count 0 |
| Decompiled GDScript lines | 95,275 |
| Full recovery | 2,984 files extracted; 1,418 resources converted; 357 lossy; 0 failed |
| Script directories | `scripts/` 142 top-level GDScript files; `scripts/minigame/` 24 files (22 `mg_*.gd`); `scripts/hp/` 25 files |
| JSON data tables | 17 in `data/` (plus one separate `ui_baru/tepi.json` UI table) |
| Text scenes / resources | 9 `.tscn`, 1 `.tres`, plus 104 converted `.res` files |
| Media/models/audio | 629 PNG, 148 WebP, 141 JPG, 108 SVG, 57 GLB, 5 glTF, 97 OGG, 27 WAV, 4 fonts |
| Recovered project size | 570 MB, 5,641 files |

An extra zero-byte `gaya_hud.gd` placeholder exists at the recovered project root; the real implementation was recovered as `scripts/gaya_hud.gd`.

### 3.4 Persistence and save integrity

- Six save slots: **`user://simpanan_1.json` … `user://simpanan_6.json`** (`JUMLAH_SLOT=6`, `file_slot()` at `scripts/game_state.gd:4538`). Legacy `user://simpanan.json` is migrated into a slot (`:4665`).
- A save is a large formatted JSON object containing time/day, cash, stock, service balance, upgrades, story/chapter state, weather/events, social relations, debts, story/phone data, activity stats and dozens of feature-specific flags (`:4690–4735`).
- Writes are atomic and verified: data is written to a temp file, read back, and renamed into place; old files are rotated to backups. There are dedicated recovery/quarantine paths (`user://simpanan_rusak`, older backup folders) and partial-slot recovery (`:4681`, `_tulis_slot_aman`, `_putar_cadangan_kedua`).
- Loading clamps or normalizes save-supplied values: stock is intersected with the catalog, prices are constrained, reputation is recomputed from rating, legacy values are migrated, and invalid/malformed values are repaired or abandoned (`:5189–5660`).
- Cash is serialized as `uang - utang_kas`; a negative saved value becomes cash 0 plus cash debt on reload (`:4703`, `:5285–5288`). This is how an overdrawn till is represented in a save.
- Autosave runs at most every 45 s, or after 10 s if at least three more customers have been served (`:4750–4777`).
- Settings are stored in `user://pengaturan.cfg`; other feature-specific `user://` files exist for Adu Laris records, leaderboard cache, analytics queues, account sessions and cloud-backup secrets.

### 3.5 New game and daily loop

New-game values (`mulai_game_baru()`, `scripts/game_state.gd:551`):

- cash **Rp630,000**, service balance **Rp50,000**, digital balance 0, energy **100**, level 1 (`tingkat=0`);
- eight products initially open: `mi_goreng`, `mi_rebus`, `telur`, `biskuit`, `air_mineral`, `sachet`, `ciki`, `permen`;
- clock starts at 09:00; day 1 starts in the shop.

Time facts:

- 05:00 is the next-day preparation start; 09:00 shop opening; 16:00 is the first allowed close time; 21:00 is the sleep threshold; 18:00 is evening; 26:00 is the day clock limit (`scripts/game_state.gd:19–25`, `:1096`). The onboarding message states the kiosk may stay open only 09:00–17:00, and **Friday is a shop holiday**; the Friday Jumatan block closes the stall around 11:30–13:00 when applicable.
- Energy drains at **0.039/min** from 07:00 to 21:00 and **0.099/min** after 21:00; running adds **0.42 energy/s**; opening requires at least 20 energy (`:1139–1170`). Rest is limited to once per day and gives +30 energy via coffee/instant noodles; energy can also be restored by an ad once per day. House renovation, vitamins and a health prayer act as drain multipliers.
- Shop and map modes share the same clock and state. Leaving the stall while customers are present dismisses them, and closing triggers daily settlement.

---

## 4. Core economy and progression

### 4.1 Difficulty rules

`ATURAN_MODE` at `scripts/game_state.gd:204–208`:

| Rule | Casual | Hard |
|---|---:|---:|
| Base queue patience | 16.0 s | 8.0 s |
| Base response/patience while being served | 6.5 s | 4.0 s |
| Extra response per additional item | 2.5 s | 1.6 s |
| Customer arrival interval | 5–11 s | 3–8 s |
| Base maximum queue | 4 | 5 |
| Chance of an ordinary multi-item order | 0.35 | 0.60 |
| Daily base cost | Rp10,000 | Rp20,000 |
| Consecutive negative-cash closes before bankruptcy | 3 | 1 |

Reputation bonuses, upgrades, events and “tired” multipliers modify these values. The order generator (`pesanan_acak`, `scripts/game_state.gd:6414`) picks 1–3 item types normally; from level 2 it has a 4%–10% chance of a long order of 4–7 types. Physical-item counts are usually 1, sometimes 2–3; a 2× target score in minigames triggers a Rp3,000 bonus (`scripts/game_state.gd:13166`).

### 4.2 Catalog, pricing and suppliers

`assets/data/barang.json` defines **37 products**: 32 physical goods and 5 digital services. Base purchase/sale prices and order weights are data-driven.

- Physical stock is capped at **100** per item; opening needs at least 2 units of stock (`MIN_STOK_BUKA=2`). Services use the separate service balance instead of stock (`saldo_layanan` starts at Rp50,000).
- Daily supplier prices are computed from the item's base cost, reputation, upgrades, an optional agent (+10%) and promo discounts, then rounded to Rp50/Rp100; sale prices are clamped between a floor above current cost and **130%** of the normal price (`HARGA_JUAL_MAKS=1.3`, `scripts/game_state.gd:7793–7854`). Price edits move in Rp100 steps below Rp10,000 and Rp500 steps at/above Rp10,000.
- QRIS payments have a base chance of **35%** when the QRIS Soundbox exists (`PELUANG_BAYAR_QRIS=0.35`). The upgrade also adds +2 s response time and +10 percentage points tip chance; physical stock is not affected.
- Deliveries take **30 s** normally; the fast-courier upgrade reduces the timer to 14 s (`DURASI_KIRIM=30`, `upgrade.json`). Customers may forgive or cancel based on patience and stock, with review/reputation consequences.

### 4.3 Daily costs, rent and bankruptcy

Daily close (`tutup_hari()`, `scripts/game_state.gd:9528`) charges:

1. base daily cost from the mode; plus
2. each owned upgrade's `biaya_hari` value (e.g. kipas Rp1,000; WiFi Rp3,000; TV warung Rp2,000).

The weekly kiosk rent is an array in `cerita.json.sewa.per_minggu`, rising with story progression: **Rp100k, Rp100k, Rp200k, Rp200k, Rp300k, Rp300k, Rp400k, Rp400k, Rp500k, Rp500k** per week. Late payment carries a 10% penalty (`denda_persen=10`). The rent owner is Pak Haji Rasyid; the final story chapter, "Kios Milik Sendiri", costs Rp30,000,000 and ends the rental arrangement.

Negative cash increments `hari_minus` at close. Bankruptcy occurs at the mode's limit (3 days Casual, 1 day Hard) or when eviction is triggered. The game stores the overdraft as `utang_kas` and can use DANA+ or reserve balance to cover it.

### 4.4 Levels, tasks and upgrades

The level table `data/tugas.json` has 10 tiers. Progression is gated by cumulative customers, items sold, revenue, plus one special task per level (streak, multi-item, daily profit, drinks, etc.). Examples:

- Level 1: 15 customers, 25 goods, Rp100,000 revenue, Rp15,000 reward; first streak target = 5.
- Level 5: 350 customers, 620 goods, Rp4.5M revenue, Rp300,000 reward; special = 20 streak.
- Level 10: 1,200 customers, 2,150 goods, Rp21M revenue, Rp1,000,000 reward; special = Rp150,000 daily profit.

Levels unlock specific products and upgrades (e.g. `kerupuk` at level 2, `minuman_energi` at level 3, `qris` at level 6, `wifi` at level 10). The full per-level customer/item/revenue/reward arrays are preserved in `data/tugas.json` and in `tingkat` handling in `GameState`.

Upgrade data (`data/upgrade.json`) is all one-time, permanent purchases; most require a level and some require another upgrade. Base prices, level gates, and effects:

| Upgrade | Lv | Base price | Effect (data values) | Daily cost |
|---|---:|---:|---|---:|
| Etalase kayu | 1 | Rp425,000 | traffic +0.06, response +1 s, multi-order chance +0.05 | — |
| Kipas angin | 2 | Rp520,000 | traffic +0.06, patience +0.25 | Rp1,000 |
| Lampu LED terang | 2 | Rp620,000 | traffic +0.05, evening traffic +0.20 | Rp1,000 |
| Spanduk baru | 3 | Rp830,000 | traffic +0.08 | — |
| Bangku tunggu | 3 | Rp940,000 | traffic +0.05, queue +1, queue patience +0.25 | — |
| Langganan kurir cepat | 4 | Rp1,040,000 | traffic +0.03, courier becomes 14 s | — |
| Radio | 5 | Rp1,245,000 | traffic +0.04, good-review chance +0.50 | Rp500 |
| QRIS Soundbox DANA | 6 | Rp1,455,000 | traffic +0.02, response +2 s, tip chance +0.10; enables QRIS | Rp500 |
| CCTV | 7 | Rp2,490,000 | traffic +0.01; event protection flag | Rp1,000 |
| Genset | 8 | Rp2,075,000 | traffic +0.02; event protection flag | Rp1,500 |
| TV warung | 9 | Rp3,190,000 | queue patience +0.30, queue +1 | Rp2,000 |
| WiFi gratis | 10 | Rp1,105,000 | traffic +0.06 | Rp3,000 |

Effect caps are `ramai=0.5` and `sabar=0.85`; traffic bonuses are additive and the LED evening bonus applies from 15:00–17:00. There is one visual-only decoration (a parked motorcycle unlocked by the “motor” wishlist) in addition to the 12 upgrades.

Upgrades have an ad-discount system (`scripts/game_state.gd:10435–10493`):

- each rewarded view reduces the price by 10 percentage points multiplicatively, up to 6 views, with a **minimum price factor of 0.40**;
- after 30 days at a level, the per-view discount becomes 30%, and at the "stuck" threshold 40%;
- an ad-free purchase makes these ad rewards immediately available without viewing;
- the first upgrade area tracks a tutorial and some upgrades require earlier ones.

### 4.5 Main story

`data/cerita.json` contains 10 chapters. Each has a level, a rupiah target, a story beat, and optional unlocks/contacts:

| # | Chapter | Level | Target |
|---:|---|---:|---:|
| 1 | Uang Pendaftaran | 1 | Rp150,000 |
| 2 | Buku dan Ospek | 2 | Rp350,000 |
| 3 | Atap Kios Bocor | 3 | Rp500,000 |
| 4 | Agus Jatuh Sakit | 4 | Rp650,000 |
| 5 | Laptop untuk Kuliah | 5 | Rp1,000,000 |
| 6 | Saung Warga | 6 | Rp1,200,000 |
| 7 | Uang Semester | 7 | Rp1,500,000 |
| 8 | Hasil Kerja Agus | 8 | Rp2,000,000 |
| 9 | Cek Kesehatan Bapak | 9 | Rp1,500,000 |
| 10 | Kios Milik Sendiri | 10 | Rp30,000,000 |

The framing story is Pak Misran's family: his son Agus is at university; the first chapters fund registration, books, dorm/living needs, a leaking roof, illness, a laptop and tuition. Later chapters introduce Agus contributing income, the protagonist's health check and finally buying the kiosk. The story system supports timed deadlines, late penalties, unlock lists, delayed dialogs when the shop is busy, and separate contact variants. It is separate from the 52 resident-event scenarios and side-story chains.

Long-term wishlist sinks (`HARGA_WISHLIST` at `scripts/game_state.gd:1244`): house Rp18,000,000 (level 6), motorcycle Rp12,000,000 (level 3), phone Rp6,000,000 (level 1), rice field Rp150,000,000 (level 6), Hajj Rp250,000,000 (level 6). The rice field yields periodic income after purchase.

---

## 5. Minigames and side jobs

### 5.1 Shared mechanics

The directory contains 22 `mg_*.gd` scripts: one base class (`mg_dasar.gd`), **20 playable entry scripts** (including the online friend-duel subclass and two "Lawan Preman" implementations), and one subclass helper (`mg_tangkis.gd`, extending `mg_silat.gd`, with no static references). These represent **18 unique display titles** because "Adu Laris" and "Lawan Preman" each have multiple scripts.

`mg_dasar.gd` provides a common 3-countdown, timer-driven score game with a HUD, touch/mouse input helpers, particles, synthesized UI sounds, pause overlay, results card and retry. Its `_akhiri()` (`scripts/minigame/mg_dasar.gd:783`) computes:

- performance `h = clamp(score / target, 0, 1)`;
- stars at **90% / 60% / 30%** for 3 / 2 / 1 stars;
- side-job pay multiplier **`clamp(0.25 + 0.75 * h / 0.9, 0.25, 1.0)`** (`pengali_hasil_kerja`, `scripts/game_state.gd:2295`), so even a poor run pays 25% and a 90% run pays full wage;
- score ≥ 2× target sets `_bonus_ganda`, which pays a **Rp3,000** bonus on completion;
- side-job tips (`tip_minigame`) round to Rp500 and are zero below 30% performance.

The base class also submits scores to work leaderboards when the activity is a registered side job.

### 5.2 Minigame and job modes

| Script | Mode / title | Notes |
|---|---|---|
| `mg_adu_laris.gd`, `mg_adu_teman.gd` | Adu Laris / vs friend | 60 s sales rush; ranked mode with 10 plays per day, 40 buyers, trophy awards 3 for a win / 1 for a draw, maximum sane revenue Rp1,250,000, season 1.3; friend variant runs through the realtime duel channel |
| `mg_bersih.gd` | Bersih-bersih masjid | target 18 |
| `mg_wipol.gd` | Bersih-bersih masjid pakai Wipol | target 100; brand-job variant |
| `mg_bungkus.gd` | Bungkus rapi | 22 s, target 18; tip job |
| `mg_cocok.gd` | Matching orders | variant targets 13–15; used by `antar`, `packing`, `sembako`, `kenduri` |
| `mg_kembalian.gd` | Hitung kembalian kilat | 24 s, target 7; registered tip Rp12,000 |
| `mg_langganan.gd` | Tebak pesanan langganan | 34 s, target 14; registered tip Rp15,000 |
| `mg_mancing.gd` | Memancing di sungai | target 5; fishing collection, bait/rod progression |
| `mg_molto.gd` | Laundry wangi Mba Giska | 60 s, target 24; brand job |
| `mg_rinso.gd` | Telusuri noda baju Ucup | 45 s; target based on `TARGET_UPAH`; brand job |
| `mg_sunlight.gd` | Cuci piring kilat pakai Sunlight | 20 s, target 35; brand job |
| `mg_ojol.gd` | Antar ojol | 3D lane-driving/riding game; comfort target 100, distance-dependent duration, traffic/coins/police/potholes |
| `mg_panen.gd` | Panen padi Abah Karta | target 34 |
| `mg_petik.gd` | Kebun buah | target depends on ripe-fruit count |
| `mg_qris.gd` | Cek QRIS | 39 s, target 4; registered tip Rp15,000 |
| `mg_silat.gd`, `mg_tinju.gd` | Lawan Preman | two implementations; 600 s and HP-based variants; `mg_tangkis.gd` helper is unreferenced |
| `mg_tata.gd` | Bikin rengginang Nenek Sumi | target 12 |
| `mg_tumpuk.gd` | Angkut material Mang Ujang | target 10 |

### 5.3 Side-job schedule and pay

`KERJA_SAMPINGAN` (`scripts/game_state.gd:2155`) defines location, NPC, time window, duration, energy cost, pay multiplier and story-event gate. Base pay by level (`upah_kerja`, `:2255`):

- levels 1–3: **Rp35,000**;
- levels 4–6: **Rp40,000**;
- levels 7–10: **Rp50,000**;
- brand jobs add **Rp5,000**;
- Friday "nasi kotak" job has a **1.25×** wage multiplier; the Friday "sembako" job has **1.5×**;
- Haji Doni's jobs additionally scale with friendship.

`kerja_daftar_hari()` (`:2445`) gives no job on day 1, normally one morning job and one night job per day, and Friday adds special jobs (`rengginang`, `kenduri`, `sembako`). Work costs 10 energy in the definitions. Ads can double a completed job's pay (`gandakan_upah_kerja` adds one extra wage; the constant shown as `BONUS_IKLAN_KERJA=1.0`). Two free-job slots per day are tracked (`KERJA_GRATIS_PER_HARI=2`); the ad-flow and `kerja_perlu_iklan` logic gate further paid/free uses.

---

## 6. World, social, story and phone systems

### 6.1 Village map and exploration

`data/peta.json` defines **15 areas** and 27 dialogue markers. Areas:

`warung` (shop + mosque, called "Warung & Masjid"), `masjid` Al-Ikhlas, `rumah` (Warga), `kamar` and `kamar_baru` (Pak Misran's room), `sawah`, `pasar`, `puskesmas` Sukamaju, `toserba` Cianjur, `angkringan` Pecel Ayam, `alun_alun`, `puskesmas_dalam`, `toserba_dalam`, `sd` (Sukamaju primary school), and `pesantren` Al-Hikmah.

`jelajah.gd` implements a 2D world with walkable polygon floors and obstacles, an on-screen joystick, interaction prompts, A* navigation for NPCs, camera movement, animated day/night/weather layers and transition portals. Walk speed is **1.35 m/s**; running is **2.1×** (1.6× under an umbrella); up to 3 NPCs spawn per area; interaction range is 0.6 m and story triggers 1.4 m (`scripts/jelajah.gd:17–31`). The road-crossing hazard is intentional: being hit triggers a hospital sequence and days of forced closure.

### 6.2 Customers and resident cast

- **13 customer archetypes** (students, office workers, ojek drivers, housewives, children, elderly, schoolgirls, santri, workers, farmers, etc.) each have a portrait, height, 3D model/animations and item preference multipliers in `pelanggan.json`.
- **14 named story characters** (`pelanggan.json.tokoh`) and **20 residents** (`warga.json.warga`) have names, dialogue trees, story flags, friendship and schedule/area data. Names recovered include Pak Galeh, Mang Jaja, Suster Wati, Teh Aat, Cak Slamet, Bravy, dr. Ferry Kusmalingga, Pak RT, Haji Doni, Nenek Sumi, Ucup, Agus, Pak Rudi, Bu Ida, Dimas, Shinta, Kang Asep and others.
- `obrolan_grup.json` adds 37 group-chat threads and 9 jokes; `varian_npc.json` supplies 15 NPC appearance variants.

### 6.3 Friendship / “akrab” system

`akrab` is a 0–100 score per resident (`scripts/game_state.gd:7070–7274`) with levels:

`Baru kenal` (0), `Kenal` (15), `Tetangga akrab` (35), `Langganan setia` (60), `Sudah seperti keluarga` (85).

Observed point deltas include +3 for a daily greeting, +8 for work, +20 for helping, -8 for refusing help, -2 when a customer is made angry, +1 when served, +4 when given credit, -6 when credit is refused and +6 for sincere repayment. The game limits repeated small gains per resident per day. Higher friendship changes visit frequency, tips/review quality and unlock triggers; `AKRAB_BONUS_MAKS=0.6` means certain outcome multipliers can gain up to +60% at friendship 100. The “akrab” prayer and variants can temporarily bypass or add score.

### 6.4 Resident events and side stories

`event.json` contains **52 event keys** (e.g. `ucup_sekolah`, `beras_abah_karta`, `pengajian_haji_doni`, `surat_kang_hasan`, `layangan_dimas`, `kas_bu_ida`, `motor_kang_asep`, `arisan_bu_ida`, `umrah_haji_doni`, `takjil_masjid`, `minimarket_ujung_jalan`, and multi-stage arcs). The table includes conditions, locations, times, dialogue, choices and effects. Longer side-story chains include:

- **Mang Jaja / parking**: `parkir_gratis` → `tata jalur darurat` → `jalur yang selalu kosong`;
- **Nenek Sumi's medicine**: `obat_nenek_sumi` → `karet kuning, karet hitam` → `obat_habis_pas_waktunya`;
- **Teh Aat's cash shortage**: `selisih_teh_aat` → `kotak susu` → `kasnya pas lagi`;
- **Cak Slamet's sambal**: `sambal_ibu` → `buat jajan ibu` → `pemasok angkringan`;
- **Pak Galeh's poems**: `puisi_pak_galeh` → `surat_untuk_bumi`;
- **Bravy's reform**: `bravy_maaf` / `bravy_maaf_lagi` → watchman or non-reconciliation endings;
- **dr. Ferry's gaming**: `dokter_rank` → `dokter push rank`.

Each chain gives multiple endings or rewards (friendship, changed NPC behavior, credit, items, renown). `cerita_warga` and per-event dictionaries in the save hold progress. The 10-chapter family story and these resident arcs are separate systems.

### 6.5 Phone and apps

`hp.gd` presents a landscape phone with **21 app entries** (`DAFTAR_APLIKASI`, `scripts/hp/hp.gd:24`):

**Wasap** (chat), **neobank**, **DANA**, **Belanja Online**, **Hadiah**, **Kotak Pesan**, **Harga Jual**, **Upgrade Warung**, **Buku Kas**, **Misi**, **Kontak**, **Teman**, **Ulasan**, **Peringkat Warung**, **Kalender**, **Peta Desa**, **Wishlist**, **Tas**, **OjekKampung**, **Kalkulator**, and **Panduan**.

They are mostly phone-sized GUIs over `GameState`, including a stock/purchase shop, digital-wallet balance and QRIS payment, price management, upgrade purchases, ledger, task tracker, contacts/friendship bars, reviews, leaderboard, calendar/alarms, village map, wishlist, inventory, side-job hub, calculator and guide. Some entries are backed by dedicated scripts under `scripts/hp/`; “Hadiah” and “Teman” open other existing systems.

### 6.6 Weather, religion, calendar and other life-sim systems

The project models Indonesian daily life beyond retail:

- weather/rain, flooding, potholes and traffic;
- Friday prayer/Jumatan, Ramadan, Eid, takjil, zakat, tarawih and Hajj;
- sleep, energy, vitamins, coffee/food, illness, hospital, insurance/health checks;
- motorcycles, fuel, installments, traffic accidents, fishing rods/bait/fish collection, fruit trees, rice field, aquarium;
- a 30-day daily-login calendar with reward tracks (including ad-free days and cosmetics), reminders and review prompts.

These systems are heavily event-driven and largely stored in the same save object. They make the project more accurately a “village life simulator with a shop” than a pure shop-management game.

---

## 7. Online, monetization, telemetry and integrity

### 7.1 Backend and public endpoints

The recovered GDScript embeds these origins/paths:

| Origin | Paths / purpose |
|---|---|
| `https://papan.neopawstudio.com` | `/papan.json` public leaderboard/config document |
| `https://neopawstudio.github.io` | `/versi.json` version/server-time/config; `/aturan.html` rules; `/privasi.html` privacy |
| `https://vfeihrxdwynivqcksxwl.supabase.co` | Supabase project for `/auth/v1/…`, `/rest/v1/rpc/…`, `/functions/v1/…`, `/realtime/v1/websocket` |
| Google Play / Apple links | Store listing and review links; Play package `com.neopawstudio.warunglife`, iOS app ID 6832916163 |
| Public support forms | Google Forms links used for help/appeal/support; exact URLs are not reproduced here |

Supabase Edge Functions observed include **`rk-q7v3`** (Play Integrity check) and **`masuk-kartu`** (card/account entry flow). RPC routes observed include **`rk_g0m3`** (device-bound cloud backup), **`rk_u6e5`** (graphics/crash-trace upload), **`rk_i2c6`** (friend presence/heartbeat), plus separate leaderboard, account-linking, work-score, Adu Laris and purchase-verification routes. Function names are deliberately opaque; the report does not treat their names as proof of server behavior.

Clients always send a Supabase publishable/anon key for REST and functions, and use the authenticated session bearer token for account RPCs. **Hardcoded client-side shared keys, HMAC material, and their values are intentionally omitted from this report**; their presence and file locations are security-relevant observations, not secrets to reproduce.

### 7.2 Accounts, cloud save and cross-device transfer

- `akun_online.gd` uses Supabase Auth. On Android it supports Google sign-in and a device-bound “card”/code flow; on iOS it also supports Apple sign-in and Apple revocation.
- A linked account is optional. The game continues offline and can later upload/download progress; a conflict-resolution path compares device and cloud progress.
- Cloud backup (`cadangan_warung.gd`) is device-bound: it derives a device identifier from the Android/Godot unique ID, stores a random local secret in `user://cadangan_hp.cfg`, and uploads a serialized save package with an HMAC-SHA256 signature over device ID + secret + payload hash (`cadangkan_warung.gd:67–120`). The server is expected to verify that signature. The analysis did not establish whether the payload itself is encrypted.
- Signed-in users have an account-linked cloud-save path; unlinked users still get the device-bound backup flow. Linking an account grants a one-time bonus (`BONUS_TAUTAN=100000`). Account deletion is implemented.
- Device transfer codes, card rotation/lockout rules, anti-replay/conflict sections and 3-device ad-free limits are present. These are signs that cloud/account code is intended to resist copying saves between unrelated devices.

### 7.3 Advertising and in-app purchases

**Ads:** `iklan_unity.gd` uses Unity Ads with Android game ID `800425443`, iOS `800432061`, placements `BP_Rewarded_Android/iOS` and `BP_Interstitial_Android/iOS`. It initializes Unity Ads with GDPR-country consent handling (32 country codes), loads rewarded and interstitial placements, has retry/backoff logic, and reports to the game whether a rewarded ad was fully watched. Ads are optional for rewards but can be forced when the game detects prohibited tampering.

**IAP:** GodotGooglePlayBilling wraps the Google Play Billing client library (the DEX includes v6 and v8 bridge classes). Product IDs from `GameState`/`dukungan.gd`:

| Product ID | Fallback display price | Benefit |
|---|---:|---|
| `tanpa_iklan` | Price from store | Permanent removal of ads; ad rewards are granted without viewing ads |
| `dukung_esteh` | Rp15,000 (iOS fallback Rp19,000) | Tip-jar support only |
| `dukung_nasipadang` | Rp35,000 (iOS fallback Rp49,000) | Tip-jar support only |
| `dukung_game_45` | Rp60,000 (iOS fallback Rp79,000) | Support + permanent ad removal |
| `dukung_game_100` | Rp99,000 (iOS fallback Rp129,000) | Highest support tier + permanent ad removal |

The game queries product details, purchases/restores non-consumables, acknowledges them, persists entitlements, verifies purchase proof through its backend (`papan_online.verifikasi_pembelian`) and has special handling for pending purchases, Google Play restore and purchase proof across devices. The same support-product IDs are used on iOS with different fallback display prices.

### 7.4 Rewarded-ad and daily-login progression levers

Ads are not just cosmetic:

- one ad per day can fully restore energy (`MAKS_IKLAN_ENERGI=1`);
- ads can add **one extra 100% wage** after a side job (`BONUS_IKLAN_KERJA=1.0`) and can offer additional work attempts;
- each upgrade ad view gives a 10% multiplicative discount (max 6 views, floor 40% of base price);
- completing a minigame at ≥2× target grants a Rp3,000 bonus;
- the permanent ad-free product makes these rewards instant, so the paid product is partly a time-saver/convenience purchase as well as ad removal.

The 30-day login calendar has a base Rp15,000 daily reward, milestone bonuses on days 4/8/12/16/20/24/26/28/30, with day 26 granting a temporary ad-free day and day 30 a cosmetic; a second 30-day calendar begins after day 30 and offers a different track (bait, supplies, vitamins, ad-free days, and a day-30 frame). If the user already owns permanent ad-free, temporary ad-free rewards convert to Rp100,000.

### 7.5 Telemetry

`analitik.gd` is a lightweight client analytics queue:

- events are queued locally (`user://analitik_antre.json`) up to 400, sent in batches of at most 60, every 180 s at most;
- a “light mode” keeps only rolling daily summaries (last 7 days) and caps tracked product entries at 60;
- tracked events cover sessions, work, ojek, fishing, fruit picking, market sales, upgrades, ads, day completion, level-ups, new games, tutorials, bankruptcy, login rewards, Adu Laris and customers;
- some sensitive purchase/name events are deliberately not sent in the normal queue;
- device ID, session ID, FPS samples, session length and screen/feature counts are collected.

This is enough to measure retention, funnel completion and performance; it is not a full behavioral recording of every click.

### 7.6 Integrity, anti-cheat and security observations

1. **Play Integrity.** On Android, `cek_integritas.gd` calls the `GodotPlayIntegrity` singleton with a base64url nonce binding shop/device ID, timestamp, random value and device fingerprint, then posts the token to `rk-q7v3` with a 45 s timeout. Success is cached for 7 days, failure is retried after 1 day. The app's DEX also contains the Play Integrity StandardIntegrity classes.
2. **Server-side verification paths.** Leaderboards, cloud saves, Adu Laris, friend presence and purchase entitlements are submitted with signatures/identifiers or authenticated sessions and compared against server responses. Purchase verification is a separate backend call, not a purely local flag.
3. **Client-side signatures.** `papan_online.gd` builds HMAC-SHA256 signatures and a second hash/key-obfuscation path, and `cadangan_warung.gd` signs backup payloads. The signing material is embedded in the client. This is useful as a speed bump but cannot be treated as a strong secret against a determined attacker; authoritative enforcement must live on the server. This is an inference from the code location, not a claim that the server is weak.
4. **Tamper/anti-cheat tiers.** `papan_online.gd` has cheat-level reporting, a `kirim_curang` path and local cache files (`user://papan_curang.json`); `game_state.gd` has paths to skip/confiscate illegal currency, revoke ad-free entitlements and messages for detected modified APKs/save injection. These systems are partly derived from client-observed signals and therefore inherit the same trust limitation.
5. **Runtime heuristics.** The game contains functions tracing emulator, PC/Google Play Games on PC and PowerVR/shader-problem GPUs, plus local test switches under `user://paksa_*` and an `uji` build feature. These look like development/QA escape hatches and compatibility heuristics; they were not executed or validated here.
6. **No server probing.** No endpoint in the list was contacted. Endpoint existence is a static observation from code and public URLs; response schemas, auth rules and rate limits are unknown.

### 7.7 Privacy-relevant permissions and links

The app declares network, notification, boot-completed, billing, advertising-ID, ad-services topics/attribution, wake-lock and foreground-service permissions. The game includes privacy/rules pages at the developer site and public help forms, plus Google/Apple account linking and account deletion. The analytics queue, advertising ID permission, Unity Ads SDK and Supabase account/cloud features are the main data-egress surfaces visible in static code. The actual privacy policy text and server retention were not fetched.

---

## 8. Finding ledger, limits and unknowns

### 8.1 High-confidence observations

| Finding | Evidence | Confidence |
|---|---|---|
| Package/stack: Godot 4.7.2, Android arm32-only, five splits, API 24–36 | REA archive/signature Evidence, aapt2, native version string, `project.binary` | High; static |
| 191 compiled GDScript files recovered, 0 decompile failures | GDRE export report; 95,275 lines in recovered scripts | High; decompiler output |
| Full project structure and assets recovered | 5,641 files, 9 scenes, 1,418 converted resources | High for extracted artifacts; resource fidelity partly lossy |
| Core loop, difficulty values, prices, upgrades, story targets | Direct constants and data tables with line refs | High; static |
| 20 playable minigame entry scripts / 18 display titles | Script inventory, inheritance graph and references | High; static |
| Supabase, Unity Ads, Play Billing and Play Integrity integration | Embedded URLs, product IDs, plugin wrappers, DEX classes | High that code exists; runtime behavior not exercised |
| Six save slots with atomic writes/backups and cloud backup signatures | `game_state.gd`/`cadangan_warung.gd` source | High; static |

### 8.2 Limitations

- **Static analysis only.** Nothing was launched; no runtime behavior, UI verification, crash paths, server responses, purchases, ads or Play Integrity results were observed. Claims about server enforcement are inferences from client calls and messages.
- **Decompiler limitations.** GDRE 2.7.4 has published bytecode definitions through Godot 4.5.0 (bytecode version 101); it decompiled this Godot 4.7.2 game with an explicitly forced 4.5 bytecode revision and reported zero failures. Comments were stripped, some inferred types/variable names and formatting may differ, and the generated project uses Godot 4.7 project metadata. The recovered GDScript is a behavioral reconstruction, not the literal original source.
- **Resource conversion is partly lossy.** 357 imported resources were marked lossy; imported textures/scenes were reconstructed from Godot export formats, and some animation/model fidelity may differ.
- **Android Java/Kotlin not decompiled.** The optional JADX MCP jar was absent. DEX class inventory, manifest metadata and signature facts are present, but method-level Java behavior of the ads/billing/integrity wrappers was not examined.
- **No native reverse engineering of the 71 MB ARM library was needed or attempted.** Engine version strings and ELF identification were sufficient for the project layer. The APK was not executed, patched, repackaged, or instrumented.
- **Secret handling.** Hardcoded keys, HMAC material, developer hashes and purchase-verification constants are omitted. The report deliberately does not turn client-side protections into bypass instructions.
- **Unused/QA paths.** Some code paths appear gated by editor/QA flags or game-state conditions; counts include data/scripts that may not all be reachable in a normal release playthrough.

### 8.3 Open questions for a follow-up

1. Exact Java/Kotlin implementation and signing behavior of the ad/billing/login/integrity plugins (JADX + a live or emulated device).
2. Runtime validation that the recovered project opens and plays under Godot 4.7.2, and which of the 357 lossy conversions visibly degrade assets.
3. Server-side rules and response schemas for leaderboard anti-cheat, purchase verification, cloud-save signatures and account linking.
4. Actual APK install/run behavior on a 32-bit ARM or compatible Android environment, including Android 16 restrictions and the Unity Ads / Play Integrity flows.

---

## 9. Reproduction commands

All commands are offline except package acquisition and URL metadata reads. Run package commands from a trusted directory outside the game workspace.

```bash
# REA 7.2.0 needs Node >= 22.23.4; Node 22.23.5 is already available via mise.
export PATH="$HOME/.local/share/mise/installs/node/22.23.5/bin:$PATH"
cd /tmp

# Archive inventory and signature Evidence
npx -y rea-agents@latest inspect-artifact '/Users/mustafa/Downloads/Warung+Life+Simulator_2.0_APKPure.xapk' \
  --detail summary --evidence_output /absolute/evidence/xapk.json --json
npx -y rea-agents@latest inspect-artifact /absolute/xapk/assetPackInstallTime.apk \
  --detail summary --evidence_output /absolute/evidence/assetpack.json --json
npx -y rea-agents@latest inspect-apk-signature /absolute/xapk/com.neopawstudio.warunglife.apk \
  --detail complete --json

# REA materialization of the asset pack (output root must not exist)
npx -y rea-agents@latest extract-artifact /absolute/xapk/assetPackInstallTime.apk \
  --output-root /absolute/extracted/assetpack --detail summary \
  --evidence_output /absolute/evidence/assetpack-extraction.json --json

# The Android-package path requires an explicitly supplied JADX MCP jar; it
# returns capability_unavailable until REA_JADX_MCP_JAR is configured.
```

Godot project recovery used the official GDRE v2.7.4 macOS build, whose downloaded zip SHA-256 was `a148b9509c2826fcc238e81c21005bf3128bdcee1a87c3f79ad943a205aa2170`:

```bash
WORK=/absolute/rea-working-dir
BIN="$WORK/tools/gdre/Godot RE Tools.app/Contents/MacOS/Godot RE Tools"
GH="$WORK/gdre-home"; mkdir -p "$GH/tmp"

# Decompile/clone the extracted asset-pack project
HOME="$GH" TMPDIR="$GH/tmp" "$BIN" --headless \
  --recover="$WORK/extracted/assetpack/assets" \
  --force-bytecode-version=4.5.0-stable --output="$WORK/recovered-project"

# Scripts only
HOME="$GH" TMPDIR="$GH/tmp" "$BIN" --headless \
  --recover="$WORK/extracted/assetpack/assets" --scripts-only \
  --force-bytecode-version=4.5.0-stable --output="$WORK/recovered-scripts"
```

The extraction logs in this workspace are [`gdre-recover-project.log`](../.rea-warung-life/evidence/gdre-recover-project.log) and [`gdre-recover-scripts.log`](../.rea-warung-life/evidence/gdre-recover-scripts.log). Output paths inside the original Evidence bundles still point to this workspace's `.rea-warung-life` layout; they are historical path observations.

Android metadata supplements:

```bash
AAPT2=/opt/homebrew/share/android-commandlinetools/build-tools/36.0.0/aapt2
"$AAPT2" dump badging com.neopawstudio.warunglife.apk

DEXDUMP=/opt/homebrew/share/android-commandlinetools/build-tools/36.0.0/dexdump
"$DEXDUMP" -l plain com.neopawstudio.warunglife.apk > classes.txt
```

---

*This report is supplied for analysis of the user-provided artifact. It contains no complete credentials, signing keys, or bypass steps, and no server interaction was performed.*
