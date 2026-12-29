# ART Simulator — Cozy Homekeeper

An Indonesian homekeeper (ART / *Asisten Rumah Tangga*) life-simulation game built with **Godot 4.7.2**. The player builds a domestic-worker career from a rented kos room to elite households through paid shifts, chores, employer trust, budgeting, remittance and neighborhood stories.

**Agents and contributors:** read [AGENTS.md](AGENTS.md), the [product boundary](docs/PRODUCT_BOUNDARIES.md) and the [current work handoff](docs/WORK_HANDOFF.md) before changing the project. [CREDITS.md](CREDITS.md) summarizes asset provenance; the exhaustive per-file release ledger is [docs/release/ASSET_PROVENANCE_LEDGER.md](docs/release/ASSET_PROVENANCE_LEDGER.md).

![ART Simulator flagship title screen](docs/release/images/title-flagship.png)

## Current production status

**Godot is the canonical implementation.**

- `godot/` — production project, scripts, assets, tests and export presets.
- `web-dist/` — tracked Godot web export.
- `src/`, `tests/core/`, `vite.config.ts`, root `index.html` and `npm test` — earlier TypeScript/Phaser/Three prototype retained for reference and unit-test history. Do **not** treat `npm run build` (`dist/`) as the shipping web build.

The game is currently authored around a **1280×720 landscape** presentation. Responsive QA also exercises 390×844 portrait, 844×390 landscape and 1024×768 tablet layouts. The TypeScript prototype's portrait PWA manifest is legacy and does not define the production orientation.

The latest internal evidence refresh is the [28 December flagship parity scorecard, refreshed 29 December](docs/audits/2026-12-28-flagship-parity-refresh/REPORT.md) with a [machine-readable metrics snapshot](docs/audits/2026-12-28-flagship-parity-refresh/METRICS.json). It records **6 PASS, 7 PARTIAL and 2 FAIL across 15 gates** against the 27 December Warung 2.0 baseline: content floors and automated QA have improved substantially, while world breadth, localization volume, production live operations, release compliance and **human validation** remain open. It is an internal refresh, not an independent audit and not a completion certificate. The [27 December audit](docs/audits/2026-12-27-quality-parity/REPORT.md) is retained as the independent Warung baseline and historical gap analysis. The current objective is a **flagship 10×–100× bar** above Warung 2.0 and the strongest peer life-sim games on each surface. The earlier [Warung 1.2 teardown](docs/research/2026-11-30-warung-life-teardown-and-gap.md) is history only.

## Product baseline (locked)

The recovered Warung Life Simulator 2.0 project settles the product and benchmark questions for this project:

- **Release model:** free-to-play live service, matching the benchmark's rewarded/interstitial ads, in-app purchases, accounts, cloud saves, leaderboards, social features, analytics and integrity checks. ART must implement these with its own code and infrastructure. A tested reference service and Godot client now cover opt-in accounts, offline-safe API access, cloud save upload/download with conflicts, export, deletion, a consent-gated gameplay analytics queue, remote config, an online leaderboard, sandbox entitlements and per-IP/auth/account rate limiting. Real ad mediation, Google Play/App Store billing and receipt verification, crash reporting, production anti-cheat, distributed limits and deployment are still pending and must not be represented as shipped.
- **Orientation:** landscape 1280×720, matching Warung's shipped sensor-landscape project. Portrait remains a graceful responsive fallback for QA, not a shipping orientation.
- **Canonical stack:** one Godot 4.7.2 implementation. The TypeScript/Phaser app is legacy and outside the release path.
- **Content direction:** Warung 2.0 is the floor, not the target. Depth is expressed through the original ART / homekeeper fantasy and must be authored, systemic and replayable rather than copied or padded.
- **Art direction:** stylized low-poly 3D with a deliberate editorial identity: original wordmark, Fraunces display typography, composed cinematic framing and stronger character finish. Warung's 2D style, story, audio, code, data and credentials are not copied.

## Flagship bar (current target)

- **Benchmark:** Warung 2.0 is the minimum. For each surface—UI/UX, menus, movement, side activities, narrative depth, art, audio, systems, live operations and release—the ceiling is the best-in-class game in that category.
- **Multipliers:** where scale is meaningful, target 10×–100× the depth, variety, responsiveness and production quality. Do not chase literal multipliers through filler counts.
- **Binary gates:** shipping, licensing, security, privacy, localisation and release readiness cannot be “10×”; they must be complete.
- **Proof:** the first flagship slice is the first ten minutes: title, onboarding, home hub, one side activity and one movement/conversation encounter. No multiplier claim counts without side-by-side captures, strict-gate evidence, device playtests and human validation.
- **Ratio system:** landscape-only. Primary surfaces share one modular type scale, spacing grid, button-height/label ratio, icon scale and corner radii rather than one-off sizes. Portrait remains a regression fallback, not a design target.

The gameplay, menu and activity UI now route every explicit type size through the shared six-step ramp (**12 / 14 / 16 / 20 / 24 / 32 px**). The same token file governs container gaps and margins, card/button padding, corner radii (**10 / 14 / 18 / 24 px** plus a full-pill token), control heights (**44 / 48 / 56 / 60 px**) and symbol-icon sizes (**16 / 24 / 32 / 64 px**). Content-driven dimensions such as portrait frames, phone-bezel sizes and scroll viewports remain layout-specific. Source-level guards keep ad-hoc type, gap, padding, radius and control-size literals out of the UI.

Daily Practice now includes nine drawn mini-activities: **Laundry Sort** (drag garments into baskets), **Sock Match** (drawn sock-card memory with tap and keyboard controls), **Fridge Sort** (a fridge-shelf vs bin board with five original food illustrations), **Fold Sequence** (a flat-lay shirt that folds stage by stage as five drawn step cards are ordered), **Stain Pick** (a stained white shirt with oil, blood and ink blotches plus three numbered treatment cards), **Spice Pick** (wooden spice bowls with turmeric, pepper, cinnamon, candlenut, shrimp paste, ginger-and-lime and nutmeg contents behind wrapped label plates), **Count Board** (a wooden dining table with tappable plates for Table Count and a kitchen counter with tappable rice cups and a steaming pot for Rice Count, both with a drawn Confirm control), **Guest Sequence and Kitchen Sequence** (progress-driven guest-room and kitchen scenes—door, greeting, shopping bag, table and chair; wok, oil, spices, rice, noodles, colander and serving bowl—behind shuffled step cards with icons, checked steps and arrow/number/Enter or gamepad selection) and **Dust Hunt** (a hand-drawn studio corner with six dust sprites, a pulsing gold target, cleaned-spot sparkles, hover names and digit/arrow/Enter keyboard play).

![Sock Match tactile sock-card memory game](docs/release/images/sock-match.png)

![Fridge Sort: four of the five original food decisions](docs/release/images/fridge-sort.png)

![Dust Hunt: glowing text tiles replaced by the drawn room with target glow and cleaned-spot feedback](docs/release/images/dust-hunt.png)

![Fold Sequence: fresh flat-lay shirt vs folded shirt with checked step cards](docs/release/images/fold-sequence.png)

![Stain Pick: oil and ink stains on a drawn white shirt with three treatment cards](docs/release/images/stain-pick.png)

![Spice Pick: drawn spice bowls replace text buttons in the cooking practice](docs/release/images/spice-pick.png)

![Count Board: tap plates on a wooden table or cups of rice beside a steaming pot](docs/release/images/count-board.png)

![Sequence scenes: the guest-room welcome and the wok filling as cooking steps are ordered](docs/release/images/sequence-scenes.png)

**Character life:** The player and every NPC now layer a limited head/neck eye-line gaze over their Idle, Talk and Walk clips. Nearby characters make eye contact and return to their animations when the target leaves. The current hero GLBs still have no facial bones or blend shapes, so facial-expression performance remains an authored asset-pipeline task.

![Character eye-line gaze: off vs active](docs/release/images/character-gaze.png)

**Conversation framing:** Staged NPC greetings now ease into a close side-on two-shot that frames both characters and the real greeting toast, then returns to the navigation camera when the greeting ends, the player moves or an overlay takes over. The camera yields to tutorials, modals, phone, practice, title/onboarding, calls and Photo mode; name labels and world prompts are hidden only while it is in frame.

![Wide gameplay view vs conversation camera](docs/release/images/conversation-camera.png)

**Player expression:** Press **Q**, gamepad **Y**, or the HUD **Emote / Gaya** button to open a radial pose wheel with four original cards: **Wave**, **Cheer**, **Talk** and **Jump**. Choosing a card closes the wheel, restores movement and holds the selected clip for its real duration (Wave 1.4 s, Celebrate 1.0 s, Talk 1.96 s, Jump 2.17 s), returning to Idle when the clip ends or the player moves. The wheel locks movement while open, hides the HUD clock/bars and world labels, and closes with Q, Esc, B or a tap outside the cards. It supports arrows/D-pad, number keys 1–4, Enter/A, mouse and touch. Cheer adds sparkles on the player; completing a shift's chores now also holds its Celebrate clip instead of flashing for a frame. This is verified by TDD and rendered real-input probes; human feel review is still required.

![Player emote wheel and a selected Wave pose](docs/release/images/emote-wheel.png)

**Neighborhood reactions:** Nearby neighbors now answer the player's emotes. They pause their street patrol or household schedule, turn toward the player and mirror **Wave**, **Cheer**, **Talk** or **Jump** using a clip fallback, then return to Idle/Walk. The nearest up to two neighbors within 3.4 m show a localized reaction popup ("Hai!", "Hore!", "Halo!", "Wah!") and can give a short voice bark. The reaction window is separate from greeting gestures, so a greeting in progress is not interrupted; static street neighbors cleanly return to Idle while walkers resume their routes. Verified by TDD and a rendered street probe; human/device validation is still required.

![Street before a Wave and after two neighbors mirror it](docs/release/images/npc-reactions.png)

**Ambient neighborhood small talk:** The street cast now speaks for itself instead of waiting for a greeting. All **15 named street neighbors** have five authored bilingual lines each (**75 lines** plus a five-line fallback set), tagged for morning, day, evening, rain or any time and chosen from the in-game clock and weather. Each neighbor also has a Ramadhan and a Lebaran line (30 more, plus two seasonal fallbacks), and the scheduler reads the in-game season. A first line can land about 4 s after entering the street, then every 11–17 s a nearby neighbor who is comfortably on-screen, not mid-greeting or mid-reaction and not already showing a popup delivers a wrapped speech bubble with a neutral voice bark. Lines avoid repeats for that neighbor and the scheduler yields to the title, onboarding, dialogue, phone, modals, tutorials, spotlights, call banners, practice, Photo mode and the emote wheel. Visible speech uses the same fade queue as other floating feedback. Verified by TDD and a rendered street probe; human/localization review remains required.

![Pak RT's authored ambient line in a wrapped speech bubble](docs/release/images/neighbor-small-talk.png)

**Pasar Pagi — a fourth walkable area:** The neighborhood now opens onto a morning market staged with four original vendor stalls and new stall geometry on the village street block. **Ibu Tini** (Warm Drinks), **Mbak Rina** (Market Snacks), **Pak Budi** (Greens & Fruit) and **Bang Ojek** (Roadside Kitchen) each sell three menus: 12 bilingual, real supply items in total, with one rotating **-20% daily special** per stall and **two portions of stock per menu per day**. Buying happens on the spot and immediately restores energy and mood; the pure market core enforces prices, discounts, stock, sell-outs, next-day resets and save sanitization. Each stall opens a responsive drawn board with a portrait, greeting, exact rupiah prices, stock and disabled sold-out or unaffordable states; the board is audited at all four viewports and in both locales. The market is reachable through a street portal and the Neighborhood map, with a return portal to the street. Verified by TDD, a rendered purchase probe and two new captures; human/device feel and economy tuning still need validation.

![Pasar Pagi: four vendor stalls on the village street](docs/release/images/pasar-pagi.png)

![Pasar Pagi vendor board with daily specials, stock and rupiah prices](docs/release/images/pasar-pagi-board.png)

**Balai Warga — a fifth walkable area:** The community hall now opens off the street and from the Neighborhood map, staged in the village house interior with new original hall props. Pak RT and Ibu Melati keep **Balai Warga RT 04**, which has a banner, noticeboard, community-fund box and three unlockable upgrade sets: neighborhood plants, a reading corner and a string-lit renovation with a woven rug. The **Papan Warga** board rotates eight bilingual community notices; reading today's notice once a day grants +6 mood and +8 XP. The **Kas Warga** fund accepts one contribution per day in Rp 5.000, Rp 10.000 or Rp 25.000 steps toward a Rp 250.000 goal and awards XP as each tier opens; the hall visibly gains its plants, bookshelf, rug and lights at the milestones. Daily limits, balance checks, completion, tier XP and save sanitization are enforced by a pure core. The responsive board is audited at four viewports and in both locales; the hall is verified by TDD, a rendered interaction probe and three captures. Human feel and economy tuning still need validation.

![Balai Warga RT 04 with noticeboard and community-fund box](docs/release/images/balai-warga.png)

![Papan Warga board with the daily notice, community fund and contribution choices](docs/release/images/balai-warga-board.png)

![Balai Warga after the plants, reading corner and renovation tiers unlock](docs/release/images/balai-warga-upgraded.png)

**Seasonal neighborhood life and ambient calls:** Ambient speech now runs in the street, **Pasar Pagi**, **Balai Warga** and **Warung Bu Tini**. Market vendors have five phase/weather lines and two seasonal lines each, plus a dynamic callout of today's actual special and price. Hall stewards have their own phase/weather and seasonal lines, plus contextual calls for today's notice and the remaining fund target. The 15 street neighbors also gain Ramadhan and Lebaran lines, and the scheduler reads the in-game season. Across the four social areas this is **164 stored bilingual ambient/chatter lines** (112 street, 28 market, 14 hall, 10 warung) plus five contextual templates. Bubbles stay on-screen-only, avoid repeats per NPC, use voice barks and yield to every overlay. Verified by TDD and a rendered probe; native-language and seasonal review still need validation.

![Ramadhan market vendor ambient call](docs/release/images/season-market-talk.png)

![Lebaran hall-steward ambient call](docs/release/images/season-hall-talk.png)

**Seasonal community events at Balai Warga:** The hall calendar now has a daily Ramadhan **Buka Puasa Bersama** (days 10–15) and a **Silaturahmi Lebaran** open house (day 16). The iftar asks for a **Rp 5.000** contribution and grants **+10 XP / +6 mood**; the open house is free and grants **+12 XP / +10 mood**. Each is claimable once per day, never transfers money into Kas Warga, and is recorded in the daily log; the same-day and rollback guards share the pure seasonal-event core and save sanitizer. Both events get their own board card above the notice and fund, with bilingual title/body, exact rupiah cost, reward line, insufficient-balance state and claimed state. The hall itself is re-dressed from the shared room without replacing base furniture: a **Marhaban Ramadhan** wall sign, lanterns and an iftar spread on the dining table for Ramadhan; a **Selamat Lebaran** sign, ketupat and parcels for Lebaran. The Ramadhan board is now part of the four-viewport UI/contrast and ID/EN LQA sweeps, the seasonal hall is part of the ten-stage performance sweep, and the headless smoke route presses the real event button. Verified by TDD, rendered probes for both event claims and three deterministic captures; human economy, copy and staging review still need validation.

![Ramadhan hall with lanterns, Marhaban sign and iftar spread](docs/release/images/ramadhan-hall.png)

![Papan Warga on day 11 with the Ramadhan iftar event card](docs/release/images/ramadhan-hall-board.png)

**Taman Bibit — a sixth walkable area:** A community seed garden opens from the Neighborhood map, with an exit portal back to the street. Four raised beds grow **kangkung, cabai, tomat and jahe**: plant a crop for its seed cost, water each bed once per calendar day, then harvest when ripe for its rupiah reward, XP and mood. Beds persist in the save; each crop has its own seed cost, two- or three-day watering requirement, harvest value and XP. The **Papan Taman** board lists every bed's growth, daily watering state and next action, including empty, growing, already-watered, ready and insufficient-balance states. The responsive board is audited at all four viewports and in both locales. Garden mode restages the shared village block with the base street planting cleared so the four raised beds read clearly; the sign, beds, crops, tool tray and harvest basket are original props. Verified by TDD, a rendered probe that harvested and replanted through the real board, and two captures; human feel and economy tuning still need validation.

![Taman Bibit with four raised beds and the Taman Bibit sign](docs/release/images/taman-bibit.png)

![Papan Taman with four crops, watering state and harvest actions](docs/release/images/taman-bibit-board.png)

**Warung Bu Tini — an ART errand, not a shop-management clone:** Warung Bu Tini is a seventh walkable area, reached from the street portal and the Neighborhood map. It is an original in-world shop already referenced by ART's RT chat, Pasar Pagi roster, phone Debt Ledger and the "Meal & Pantry Box" economy. **Warung Life Simulator 2.0 is only the benchmark we are trying to beat; this is not a shop-running mode and uses none of its assets, story, code or data.** The player is still ART (the homekeeper): buy one of four packaged household goods immediately for cash (teh kotak, air jahe, sabun mandi, sampo), take one **Nasi Bungkus** per day on kasbon for Rp 12.000 (+20 energy, +8 mood) with no cash advance, and settle what she owes at the counter. The kasbon is recorded in the shared debt ledger, blocked at the Rp 100.000 cap once per day, and guarded against same-day and rollback claims; the counter also shows unpaid debt rows with pay actions and the existing Rp 25.000 emergency loan. The responsive **Buku Warung** board shows exact rupiah costs, unavailable/claimed states, bilingual copy, and its debt-state layout is audited separately at all four viewports. The stage hides the family living-room set, keeps the kitchen as back-of-house and builds shelves, cash tin, jars, rice sacks and warm lamps from original geometry. The warung is part of the ten-stage performance sweep, and the headless smoke route enters, opens the ledger and returns to the street. Verified by TDD, a rendered probe that bought a good, took the kasbon, paid it off and borrowed the emergency loan, and two captures; human economy, copy, cultural and staging review still need validation.

![Warung Bu Tini with shelves, counter and the Belanja interaction prompt](docs/release/images/warung-bu-tini.png)

![Buku Warung with the daily rice-pack kasbon and four shelf goods](docs/release/images/buku-warung.png)

**Kantor Agensi ART — the eighth walkable area:** An original career-services office opens from the street portal and the Neighborhood map, with an exit portal back. The stage dresses the shared room with a desk, career board, certificate frames, filing cabinet and waiting chair built from original geometry. The responsive **Papan Karier** board shows the active career tier, XP to the next tier, certification progress and next requirements, plus a rotating bilingual daily tip. A **Konsultasi Karier** button grants **+4 XP / +3 mood** once per calendar day; the save records `career_office_day`, sanitized against negative values, and a second same-day consultation is rejected. The map now uses a 4-column desktop or 2-column narrow destination grid so the eighth place keeps the audited touch targets. It is part of the ten-stage performance sweep, the four-viewport UI/contrast and ID/EN LQA sweeps, the headless smoke route (enters, opens the board, presses the real consultation button and exits) and deterministic captures. Verified by TDD; human career balance, copy and staging review still need validation.

![Kantor Agensi ART with career board, desk, certificate frames and filing cabinet](docs/release/images/career-office.png)

![Papan Karier showing career stage, certification progress and daily consultation](docs/release/images/career-office-board.png)

**Posyandu Melati — the ninth walkable area:** An original neighborhood health post opens from the street portal and the Neighborhood map, with an exit portal back. The stage dresses the shared room with a banner, a **KARTU TUMBUH** board, a standing child scale, a records desk, a hand-washing station, a toy corner and a low waiting bench built from original geometry. The responsive **Papan Tumbuh** board rotates **ten days of 30 children** (three children a day). Each card shows the child's age, last month's weight and today's weight; the player cycles **Naik / Tetap / Turun** for all three and saves. A perfect day grants **+4 XP / +3 mood**; two correct grants **+2 XP / +2 mood**; one or none grants **+1 XP / +1 mood**. The daily action stamps `posyandu_day`, adds three to the sanitized `posyandu_records` count (capped at 99,999), rejects a second visit that day and writes a bilingual daily-log entry. Five rotating bilingual Posyandu notes add a health-literacy voice. The records are illustrative project-authored data, not medical advice. It is covered by TDD, the ten-stage performance sweep, the four-viewport UI/contrast and ID/EN LQA sweeps and two deterministic captures; the Android build reached the nine-place map, entered Posyandu Melati, saved a perfect three-child record and restored the save. Human/cultural/health-copy review and motion/feel review still need validation.

![Posyandu Melati with the growth board, scale, records desk, poster and waiting bench](docs/release/images/posyandu-melati.jpg)

![Papan Tumbuh with three child cards, trend controls and the Save button](docs/release/images/posyandu-board.jpg)

**Surat dari Kampung — family letters that continue after the remittance goal:** The phone now has a 22nd app, **Surat Kampung / Letters Home**. After the Kirim Kampung goal completes, **twelve bilingual letters** from Ibu and Adik arrive at two-day intervals. The reader shows one letter at a time with previous/next navigation; each letter has two reply choices, and replying grants +2 mood once per letter and reveals the family's response. Unread letters contribute to the phone badge; `remittance_completed_day`, `letters_seen_count` and `letters_replied` are in the save schema and sanitizer, including migration for saves that completed the goal before the feature existed. The board is audited at four viewports and in both locales and is covered by the deterministic capture, TDD, the four-viewport UI/contrast and ID/EN LQA sweeps, and the final gate. The current Android APK reached the app through the phone grid (including a real body-swipe scroll), showed locked and seeded-unlocked letters, and completed a reply; the current Web build reached the locked app state. Verified by TDD; human editorial, cultural and tone review still need validation.

![Surat dari Kampung reader with a family letter and reply choices](docs/release/images/village-letters.png)

**Retention — Papan Rezeki:** A **30-stamp, two-track daily board** now sits beside the 7-day streak, 10 daily missions and badges. Each calendar date allows one stamp: choose **Hemat** (rupiah + XP) or **Tenang** (mood + energy); the other track is forfeited for that day. Every fifth stamp is a larger milestone, stamp 30 completes the cycle and a fresh cycle begins. The board draws all 30 stamps with the chosen track marked, guards against duplicate and backward-clock claims, preserves progress across missed dates and safely sanitizes save tampering. It is opened from the Missions modal and drives the daily HUD star. Verified by TDD and rendered probes; long-term retention impact still requires human/live measurement.

![Papan Rezeki: 30-stamp board with Savings and Calm tracks before and after claiming](docs/release/images/rezeki-board.png)

**Adaptive music:** Each of the six original themes now plays as a synchronized three-layer vertical mix—its base arrangement plus a soft motion stem (shaker and low pulse) and a melody-true sparkle stem. A two-deck director crossfades themes over 1.6 s instead of cutting, and the motion and sparkle gains follow context (title, home idle/walking, street, shift, night) while dipping under overlays. All stems are synthesized in-engine from shared catalog melodies and loop sample-aligned. The figure below is structural evidence, not a substitute for a human listening test.

![Adaptive music stems and context mix targets](docs/release/images/adaptive-music.png)

**Accessibility & live localization:** Settings includes **Reduce Camera Motion**, which disables camera punch/shake, the idle storybook camera sweep, title sway and the conversation two-shot while keeping navigation responsive; it now also follows the operating system's reduce-motion preference (shown as **On (System)** and locked while the OS requests it). **Text & UI Size** cycles **100% / 115% / 130%** for the whole interface, persists in the save, and reapplies at boot and after a reset. Language switching takes effect live in-session: the HUD, practice header and side rail, and the 3D portal and NPC name labels all re-localize without a restart. Godot 4.7's native accessibility metadata is now used for screen readers: modal titles, toasts and dialogue are polite live regions; the icon-only modal close control has a localized accessible name and description; energy and mood bars are named; and the full-screen dialogue control is labelled. An opt-in **Read UI Aloud** setting (persisted `read_aloud`) uses the device system TTS voice to speak modal titles, dialogue, notifications and the focused control, selecting Indonesian when available and falling back to English; when no system voice exists, the control says so and stays disabled. A windowed macOS probe found 180 voices with an Indonesian voice, and the Android emulator exposes Google TTS. Human screen-reader, narration-listening and accessibility review is still missing; colour-vision and haptic options and broader assistive-technology coverage remain open.

![Reduce Motion off vs on: idle storybook camera vs held navigation camera](docs/release/images/reduce-motion.png)

![Settings at 130% with the Text & UI Size and Read UI Aloud controls](docs/release/images/settings-large-text.png)

![Android Settings showing Bacakan UI enabled and persisted](docs/release/images/android-accessibility-r52.jpg)

![Live language switch: Indonesian practice screen vs English practice screen](docs/release/images/language-switch.png)

**Narrative depth:** The neighborhood now carries **30 bilingual household dilemmas** (six per career tier) and an **18-day RT 04 group chat**. Five new original stories cover a morning bathroom rota, children playing ball in the alley, holiday trash, a scorched wedding kebaya and a hidden report card; four new chat days cover the alley lamp, shared seedlings, a book-swap shelf and the co-op market morning. The chat header member count is now derived from the roster instead of a fixed number.

![New tier dilemma and Day 18 neighborhood chat](docs/release/images/narrative-expansion.png)

**Gamepad support:** A standard gamepad now drives movement and interaction with the left stick/D-pad, A (act/confirm) and B (back); **Y** opens the four-card emote wheel, where D-pad chooses and A plays. Native buttons receive A through a runtime `ui_accept` mapping; dialogue advances with A, Space, E or Enter; B backs out of the phone, modals, practice and Photo mode. All nine drawn boards poll the gamepad cursor and keep focus inside the board. Settings now documents keyboard, touch and gamepad controls. World prompts, task hints and dialogue hints switch live between keyboard `[E]`, gamepad `[A]` and touch Tap/Ketuk wording as the active device changes. This is verified with simulated joypad, key and touch events in headless TDD and runtime probes; physical controller checks remain open.

![Settings controls help including Q/Y emotes and a board cursor under D-pad focus](docs/release/images/gamepad-support.png)

![World prompts following the active input device](docs/release/images/input-prompts.png)

## Play locally

1. Install Godot **4.7.2** (standard build; no C#).
2. Open `godot/project.godot` or run:

```bash
GODOT_BIN=/path/to/Godot godot --path godot
```

The first launch imports the 3D scenes, textures and lightmaps. Use the keyboard/mouse, the on-screen joystick or a standard gamepad (left stick/D-pad, A, B, Y for emotes); press Q for the emote wheel. The in-game Settings screen documents controls.

## Builds

```bash
# Web (writes the tracked Godot export in web-dist/)
GODOT_BIN=/path/to/Godot bash scripts/export_web.sh

# Local Web QA against production-like gzip delivery
python3 scripts/serve_web.py --port 8787 &
ART_CHROMIUM_BIN=/path/to/chromium python3 scripts/qa_live_web.py --url http://127.0.0.1:8787

# Android debug APK (requires Android SDK/export template setup)
GODOT_BIN=/path/to/Godot bash scripts/export_android.sh

# Current iOS development archive (requires Xcode, an Apple Development team and the iOS template)
GODOT_BIN=/path/to/Godot GODOT_HOME=/path/to/godot-template-home \
IOS_TEAM_ID=<team-id> IOS_OUTPUT_DIR=/tmp/art-quality-audit/godot/r52-ios \
IOS_ARCHIVE_NAME=ART-Simulator-r23.xcarchive bash scripts/export_ios.sh
```

`scripts/export_web.sh` imports, runs Godot TDD, and exports Web. `scripts/export_android.sh` imports mobile textures, runs Godot TDD, exports `build/art-simulator-debug.apk`, verifies the signature when `apksigner` is available and records its SHA-256. The Android export requires the Godot 4.7.2 export templates, Android SDK/build tools and Java; the project keeps ETC2/ASTC texture compression and the INTERNET permission enabled for it. The iOS export preset and debug workflow are in `godot/export_presets.cfg` and `.github/workflows/ios-build.yml`. `scripts/export_ios.sh` builds a current development-signed iOS device archive: it runs import/TDD, temporarily supplies `IOS_TEAM_ID` to the preset, applies the Godot 4.7.2 template shim, restores the preset, and verifies codesign and pack equality. Set `GODOT_HOME` when the iOS template is installed in an isolated home rather than the default one.

The tracked **Web bundle was refreshed on 29 December 2026**: `web-dist/index.pck` is 74,913,668 bytes (54,531,687 bytes gzip wire), using desktop S3TC/BPTC VRAM formats and excluding the Android-only OGG bank to stay under the 95 MB PCK guard. It includes nine walkable areas including Kantor Agensi ART and Posyandu Melati, the Surat Kampung family-letter app, the Text & UI Size setting, screen-reader semantics and the Read UI Aloud narrator, project-authored Idle/Jump/Talk/Turn_L/Walk motion in all 15 character GLBs, and the packaged Fraunces/DejaVu licence notices. The final local Web-enabled gate passed **12/12**. The Round 46 bundle run reached Settings, cycled the interface to 130% and confirmed persistence after reload with zero console errors; the Round 44 bundle run covered title → onboarding → home → phone grid → Surat Kampung, and the earlier bundle covered map → office. It is **not production-deployed**; see [Web build evidence](docs/release/WEB_BUILD_EVIDENCE.md).

![ART Simulator Web home screen at 1280×720](docs/release/images/web-home-1.6.0.jpg)

The latest locally verified Android artifact, toolchain hashes, emulator smoke and remaining signing blockers are recorded in [docs/release/ANDROID_BUILD_EVIDENCE.md](docs/release/ANDROID_BUILD_EVIDENCE.md). It is a debug-signed development build, not a store release.

The current iOS development archive (**r23**, 29 December, 1.6.0/16) was built and codesign-verified from the current tree with `scripts/export_ios.sh`; its pack is 76,724,596 bytes with SHA-256 `445a5f1bab36591009804bd9d6d4599e2a07f0fdb1f8bff8ee2d1b04ef289668`. It includes Posyandu Melati, the accessibility/narration slice, the project-authored character motion and the packaged Fraunces OFL and DejaVu notice texts. It is an arm64 Release archive signed for the maintainer's Personal Team and **has not been installed or launched**: the physical iPhone was still unavailable at build time and retains the stale r15 pack. See [iOS build evidence](docs/release/IOS_BUILD_EVIDENCE.md).

Release-compliance drafts and the current launch-blocker list are under [docs/release/](docs/release/): the [privacy policy draft](docs/release/PRIVACY_POLICY_DRAFT.md), [terms draft](docs/release/TERMS_OF_SERVICE_DRAFT.md), [data-safety worksheet](docs/release/DATA_SAFETY_WORKSHEET.md) and [release-readiness checklist](docs/release/RELEASE_READINESS.md). These contain marked placeholders and are **not published legal documents**. The in-game **Settings → Privacy & Data Center** gives players a bilingual summary of what the current build actually does. The reference live-ops service also now serves a public bilingual **`/delete-account`** page — sign-in, optional JSON export, password re-entry, explicit irreversible confirmation and deletion — covered by two new Python tests (the Python suite is now 23) and a clean local browser run through export and deletion. It is a reference implementation only and is **not published at production HTTPS**, so the store-listing public-deletion requirement remains open; see [the confirmation step](docs/release/images/public-delete-step2.jpg) and [live-ops notes](services/live_ops/README.md).

## Quality checks

The unified gate is portable; pass a Godot binary with `--godot-bin` or `GODOT_BIN`:

```bash
npm ci

python3 scripts/qa_gate.py \
  --godot-bin /path/to/Godot \
  --skip-live-web --skip-vision \
  --report qa-scorecard.json
```

The gate runs:

- Godot TDD (`godot/tests/run_tests.gd`) and the main-scene smoke test;
- Vitest (`tests/core/`) and the Python tests (`tests/`, including the live-ops HTTP integration suite);
- a real Godot HTTP client round trip against the reference live-ops service on an ephemeral port, covering registration, cloud-save revisions and conflicts, remote-config-driven leaderboard load, a persisted consent-gated analytics queue, sandbox purchase verification, entitlements, export and account deletion;
- Godot UI/UX QA across four viewports (layout, 44 px touch targets, WCAG AA text contrast, ID/EN LQA, economy Monte Carlo, monkey fuzz, full-loop E2E and synthesized-audio PCM checks);
- rendered performance telemetry (draw calls, primitives, texture VRAM, frame time);
- asset, GLB triangle, lightmap, texture and PCK-budget audits.

Add `--perf-strict` on reference hardware to enforce the audit frame budgets (average ≤11.2 ms, p95 ≤16.7 ms). The performance suite uses 8 warm-up frames plus 30 measured frames for each of the home, street, shift, Pasar Pagi, default Balai Warga, Ramadhan Balai Warga, Taman Bibit, Warung Bu Tini, Kantor Agensi ART and Posyandu Melati stages and reports per-stage metrics. CI runs the same suites but does not apply strict frame-time budgets on software-rendered runners.

### Quiet verification

Renderer-dependent checks never need to appear on the desktop. On macOS, the gate runs the performance and screenshot passes through `scripts/quiet_render.py`. It activates and hides the Godot app just before its first window appears, then keeps it hidden while rendering. Minimizing is not used because Godot stops rendering a minimized window. The logic, layout, contrast, LQA, economy, fuzz, end-to-end and live-ops suites already run with `--headless`.

The hidden window still performs real GPU work: the latest ten-stage run reports up to 600 draw calls, 174,968 primitives and 149.4 MB texture VRAM. Its frame times omit window-server presentation, so **5.6 ms average / 10.7 ms p95** is a regression lower bound, not an on-screen benchmark; the last visible-window reference, from the earlier three-stage run, was **8.5 ms / 13.6 ms**. Set `ART_QA_VISIBLE_RENDER=1` if an on-screen run is explicitly needed. Manual rendered runs can use `python3 scripts/quiet_render.py --timeout 180 -- <godot command>`; this requires PyObjC (AppKit) and falls back to a visible window with a warning when it is unavailable.

CI runs the full offline gate on every push and pull request in `.github/workflows/quality.yml`. Latest local strict verification, with macOS Low Power Mode off and rendered checks hidden: **2,890 Godot assertions passing, 48 Vitest tests passing, 23 Python tests passing, 25 live-ops client checks passing, and 11/11 offline gate suites green**, plus the **local Web live-web suite** passing in the Web-enabled run (**12/12**), including bilingual privacy-center coverage, full-loop E2E, a **138-stream audio audit** covering all adaptive stems and **138 imported OGG mobile bank assets**, with **1,151 UI buttons checked in strict performance mode (5.6 ms avg, 10.7 ms p95 hidden-window regression measurement; up to 600 draw calls and 174,968 primitives, worst contrast 4.54 across 1,013 checks)**, plus **576 controls in two 130% large-text accessibility passes with zero layout violations**. The button total dropped from 1,055 because the eight text buttons per viewport in Sock Match were intentionally replaced by the drawn card board, from 1,023 to 1,015 when Fridge Sort's two text buttons per viewport were replaced by drawn zones, and from 1,015 to 991 when Dust Hunt's six text buttons per viewport were replaced by the drawn room. It rose from 991 to 995 when the Reduce Motion setting was added across the four audit viewports, then fell to 975 when Fold Sequence's five text buttons per viewport were replaced by the drawn board, to 963 when Stain Pick's three treatment buttons per viewport became drawn choice cards, and to 951 when Spice Pick's three answer buttons per viewport became drawn spice bowls. It fell to 927 when Table Count's and Rice Count's three controls per viewport each became tappable plates, rice cups and a drawn Confirm control, and to 887 when Guest Sequence and Kitchen Sequence's five text buttons per viewport each became drawn scene cards. It rose to 891 when the HUD Emote button was added across the four audit viewports. The Papan Rezeki track buttons remained outside the four-viewport sweep at 891; the total rose to 947 when the map gained the Pasar Pagi destination and the sweep began opening the Pasar Pagi market board (12 offer buttons, the modal close and one map destination per viewport), then to 971 when the map gained Balai Warga and the sweep began opening the Papan Warga board (four action buttons, the modal close and one map destination per viewport), then to 995 when the map gained Taman Bibit and the sweep began opening the Papan Taman board (four action buttons, the modal close and one map destination per viewport), then to 1,019 when the sweep began opening a separate Ramadhan Papan Warga board (five board buttons and the modal close per viewport), then to 1,083 when the sweep gained Warung Bu Tini per viewport: one map destination button, the six-button base Buku Warung board plus close, and a separate outstanding-debt board with one extra pay button plus close, then to **1,095** when the map gained Kantor Agensi ART and the sweep began opening the Papan Karier board (one consultation button, the modal close and one map destination per viewport), then to **1,119** when the phone gained Surat Kampung and the letters board entered the sweeps (one new app tile plus two reply buttons, two navigation buttons and the modal close per viewport), then to **1,123** when Settings gained the Text & UI Size control (one new button per viewport), then to **1,147** when the map gained Posyandu Melati and the sweep began opening the Papan Tumbuh board (three trend buttons, the Save button, the modal close and one new map destination per viewport), then to **1,151** when Settings gained the Bacakan UI narrator control (one new button per viewport). Always use the latest gate output rather than a copied count.

## Human validation and current Android test build

**Human validation is still missing.** A complete, ready-to-run protocol is in the [human validation kit](docs/release/HUMAN_VALIDATION_KIT.md) with a [session record template](docs/release/HUMAN_VALIDATION_RESULTS_TEMPLATE.md). Gate 15 stays **FAIL** until real sessions cover onboarding, gameplay, physical controller, audio listening, physical Android devices and blind visual review.

The current **29 December Round 52 Android debug build** (1.6.0 / code 16, SHA-256 `a310cdece0e4fc25d5c54436ea54cb44ee7c41ce13aef3a87093ae58c2c267a2`, 134,327,243 bytes) was installed on the cached 1280×720 Android 16 AVD and launch-checked: it started, logged the imported audio bank with no fatal/script errors, and the device save still matched SHA-256 `8326984b…`. The run opened Settings, confirmed the new **Bacakan UI** control is enabled with Google TTS, toggled it to **Aktif**, and verified the saved `"read_aloud": true` survived a force-stop; the original save was restored byte-for-byte afterward. It adds the accessibility/narration slice while keeping Posyandu Melati, the project-authored character motion and the **Fraunces OFL and DejaVu notices** inside the APK; the Round 46 runtime check remains the evidence for the Settings menu, the body-swipe to **Text & UI Size**, the 100%→130% cycle and restart persistence. Round 44 remains the runtime evidence for the saved-day home, eight-destination map, **Kantor Agensi ART**, phone-grid body-swipe, Surat Kampung and the seeded letter reply. It is a signed-debug test artifact, not a store release. **Android audio uses an imported OGG bank** of all 138 streams, avoiding Godot 4.7.2's generated in-memory WAV/AudioTrack crash ([Godot issue #126555](https://github.com/godotengine/godot/issues/126555)); desktop and iOS keep the generated path. The current build logged `[ART audio] backend=imported_ogg imported_bank_assets=138` with no fatal/script errors; the Round 40 run showed active SFX/BGM toggles. The same build fixes **touch list scrolling**: body drags scroll Settings, Buku Warung and the phone app grid while short taps still activate Controls, with no fatal signal through onboarding-to-gameplay. Human listening and physical-touch/device validation remain outstanding. See the [Android build evidence](docs/release/ANDROID_BUILD_EVIDENCE.md) and [touch-scroll evidence](docs/release/android-touch-scroll-evidence-2026-12-29.md).

## Project layout

```text
godot/
  src/core/        Pure-ish rules: economy, progression, career, chores, calls,
                   save store, retention, stories, quests, neighborhood, audio synth
  src/scenes/      Main game scene/controller, player controller, chore hotspots
  tests/           TDD harness, QA metrics, capture tools
  assets/          3D models, textures, lightmaps, portraits, UI, fonts, imported audio bank
  scenes/          Main and prototype scenes
scripts/           QA runners, asset audits, export scripts, icon generator, audio-bank build
services/          Reference live-operations service (Python + SQLite) and deployment notes
docs/
  audits/          Quality parity audits and rendered evidence
  release/         Build evidence and release-readiness records
  plans/           Historical implementation plans
  research/        Benchmark teardowns (check the date and baseline version)
```

## Content and systems

- 5 career tiers (kamar kos, kampung, perumahan 36/72, perumahan 45/90, cluster elite) plus 5 claimable professional certifications, forming 10 visible career milestones with distinct challenges and rewards.
- 6 chore types across rhythm/scrub/align mini-loops plus 14 Daily Practice activities across 8 more mechanics, 3 outfits with colorways and 4 skill tracks.
- 10 story chapters plus an epilogue, with a one-time interactive decision in every chapter; 4 wishlist goals and 7 post-epilogue investments; 30 household dilemmas, 10 staged neighbor arcs, 10 street incidents and an 18-day neighborhood chat feed.
- 25 supply-shop items, 15 kos upgrades, 4 decor items, 3 outfits with colorways and 4 skill tracks.
- Nine walkable areas (home, street, employer shifts, the Pasar Pagi market, the Balai Warga community hall, the Taman Bibit seed garden, Warung Bu Tini, Kantor Agensi ART and Posyandu Melati) across five tier contexts, with 12 market menus, eight community notices, a three-tier hall fund, a seasonal Ramadhan/Lebaran event calendar, a four-bed community garden growing four crops, a daily career consultation with rotating bilingual tips and a daily toddler-growth recording of 30 rotating child records with five bilingual health notes.
- Season-aware neighborhood life: 164 stored bilingual ambient/chatter lines across the street, Pasar Pagi, Balai Warga and Warung Bu Tini, including Ramadhan and Lebaran lines plus contextual special, notice, fund and kasbon calls.
- 22 phone apps, Daily Practice inside Skills, save slots, daily login/streak, 30-stamp two-track Papan Rezeki board, 10 missions, badges, reviews, local leaderboard, share card, remittance, family letters and employer trust/call systems.
- 15 named street neighbors and 10 named employer households (25-character cast), with per-household portraits, greetings, schedules, review voices and story hooks.
- Adaptive procedural score (6 music themes with 12 synchronized layers), 8 layered ambience beds, 64 foley/UI cues and 48 character reaction barks — 138 generated streams, also committed as the imported Android OGG bank, with no third-party audio.
- A bilingual Indonesian/English UI with automated LQA.

The content expansion toward Warung Life Simulator 2.0 parity is tracked in the 28 December scorecard and [release readiness](docs/release/RELEASE_READINESS.md), and should be implemented in tested slices. The largest remaining gaps are localizable English volume (617 `_t()` call sites plus data-authored bilingual catalogs — 164 stored ambient/chatter lines, seven career tips, twelve family letters with 24 reply choices, five Posyandu health notes, market vendor/menu copy, eight community notices, seasonal event copy and the warung, hall, garden, Posyandu and career-office board/crop copy — vs the 8,967-entry benchmark), world breadth (9 walkable areas plus 5 tier contexts, still below 15 benchmark areas) and production live-service/release work; the 30-stamp two-track retention ladder, the season-extended named-neighbor ambient catalog, the four-stall Pasar Pagi market, the Balai Warga community hall, seasonal ambient calls, the Ramadhan/Lebaran hall event calendar, the customer-side Warung Bu Tini shop, the four-bed Taman Bibit garden, the Kantor Agensi ART career office and Posyandu Melati are now implemented, and human playtest validation is still required.

## Assets and attribution

See [CREDITS.md](CREDITS.md) and the [release asset provenance ledger](docs/release/ASSET_PROVENANCE_LEDGER.md). The app icons and other UI art under `godot/assets/ui/` are generated by the project scripts from geometric primitives and contain no third-party artwork. The ledger inventories all **823** non-generated release files with SHA-256 hashes. **All 823 entries are cleared, with zero unresolved entries and no open provenance blockers.** All seven character clips in every GLB are project-authored: `Clean` and `Celebrate` by the character builder, and `Idle`, `Jump`, `Talk`, `Turn_L` and `Walk` by the procedural motion generator that replaced the upstream third-party capture in Round 49. Both font notices are included in the Web PCK and Android/iOS builds. This is an evidence inventory, not legal clearance.

## Notes

- The warung-life reverse-engineering artifacts in `.rea-warung-life/` and `warung-life-re/` are reference material, not part of the production game.
- The raw benchmark extraction under `.rea-warung-life/` is intentionally local and git-ignored; it contains third-party assets and recovered competitor code. The written analysis is `warung-life-re/REPORT.md`.
- Do not copy Warung Life Simulator's proprietary story, art, audio, code, names or data. Use it only as a quality/depth benchmark.
