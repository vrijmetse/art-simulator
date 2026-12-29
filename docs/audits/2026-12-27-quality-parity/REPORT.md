# Quality Parity Audit: Warung Life Simulator 2.0 vs ART Simulator

> **Superseded for ART status (28 December 2026):** This audit remains the independent Warung 2.0 baseline, but its ART measurements and verdicts (1,803 assertions, no audio, red LQA, 13 apps) are stale. See the [28 December flagship refresh](../2026-12-28-flagship-parity-refresh/REPORT.md) for current ART evidence, 15 gates and the remaining human-validation/live-production gaps. This file is history, not the current ceiling.

**Audit date:** 27 December 2026  
**Repository:** `/Users/mustafa/IdeaProjects/art-simulator` at commit `addad8f` (latest game-code commit `5f11b41`)  
**Warung target:** supplied `Warung+Life+Simulator_2.0_APKPure.xapk`, package `com.neopawstudio.warunglife` v2.0 (code 68)  
**ART target:** Godot 4.7.2 project in `godot/`, Godot web export in `web-dist/`, plus the separate TypeScript implementation in `src/`  
**Method:** static comparison plus independent local execution of ART's Godot and TypeScript checks. Warung was not launched and no game backend was contacted.

> **Bottom line:** ART is **not yet at quality parity** with Warung Life Simulator 2.0. It is genuinely ahead in automated testing, runtime-measured performance headroom, 3D scene technology, and bilingual QA infrastructure. It is behind on **content volume and density, activity variety, audio richness, visual polish, live-service/release capability, and baseline accuracy**. The current ART QA gate is also **red**, due to one reproducible LQA false positive, so the repository's “12/12 green” documentation cannot be accepted without correction.

The audit uses 14 quality gates. Current result: **3 PASS, 3 PARTIAL, 8 FAIL**. PASS means at or above the benchmark for that gate, not that no further work is possible.

| Gate | Verdict |
|---|---|
| 1. Core loop and progression design | **PASS** |
| 2. Content breadth | **FAIL** |
| 3. Narrative, NPC and event depth | **FAIL** |
| 4. Activity/minigame variety | **FAIL** |
| 5. Visual art direction, staging and character polish | **PARTIAL** |
| 6. Audio and feel | **FAIL** |
| 7. UX and mobile ergonomics | **PARTIAL** |
| 8. Accessibility and localization | **PARTIAL** |
| 9. Engineering quality and automated tests | **PASS** |
| 10. QA gate and CI trust | **FAIL** |
| 11. Performance and build footprint | **PASS** (desktop measured; mobile unproven) |
| 12. Live operations, monetization and analytics | **FAIL** (vs Warung's live-service bar) |
| 13. Release readiness, compliance and licensing | **FAIL** |
| 14. Documentation and single source of truth | **FAIL** |

---

## 1. Scope, evidence and what was actually run

### 1.1 Sources

| Source | Use |
|---|---|
| [`warung-life-re/REPORT.md`](../../../warung-life-re/REPORT.md) and REA Evidence bundles | Warung 2.0 stack, content counts, formulas, backend, monetization and limits |
| [`docs/research/2026-11-30-warung-life-teardown-and-gap.md`](../../research/2026-11-30-warung-life-teardown-and-gap.md) | The repository's existing gap analysis; audited and found to target Warung **1.2**, not 2.0 |
| `godot/` | ART production implementation, tests, export presets and assets |
| `src/`, `tests/`, `package.json`, `vite.config.ts` | Separate TypeScript/Phaser/Three implementation and its tests |
| `web-dist/` (tracked web export), `scripts/export_*.sh`, `.github/workflows/` | Release artifact and CI state |
| Existing planning docs | Claims checked against measured behavior; not treated as evidence of pass |

### 1.2 Independent ART test run

Godot 4.7.2.stable.official (macOS universal build, zip SHA-256 verified as `c58a24e31d720be9d62f60cb5627c4e695fb72f21b0cfe1bc9ccaa9a3b3ba63e`) was run headlessly and windowed against the imported project on this Mac. Isolated home/temp directories were used so no user profile state was reused.

| Check | Result | Notes |
|---|---|---|
| Godot TDD (`tests/run_tests.gd`) | **PASS — 1,803 passed, 0 failed** | Deep logic/regression coverage |
| Main-scene smoke (`--smoke-test`) | **PASS** | Exits 0; reports balance/xp/mood; emits exit-time leak warnings |
| Godot UI QA (`run_qa_metrics.gd --ui-only`) | **FAIL overall — 6 pass, 1 fail** | Suite 5 LQA: one `Rp 0` finding (false positive; see §5.5) |
| Godot performance QA (`run_qa_metrics.gd --perf-only`) | **PASS** | avg 11.2 ms, p95 22.2 ms, 193 max draw calls, 124,494 max primitives, 126.7 MB texture VRAM |
| Asset/mesh/PCK audit (`scripts/qa_assets_audit.py`) | **PASS — 0 violations** | 27 GLBs, max 198,060 triangles, 10 lightmaps, web PCK 73,919,800 bytes / 768 files |
| TypeScript Vitest | **PASS — 48/48 across 17 files** | Separate implementation, not the Godot game |
| TypeScript production build (`npm run build`) | **PASS** | Vite build succeeds; warns about the 1.48 MB Phaser chunk |
| Python QA unit tests (`tests/test_qa_gate.py`) | **PASS — 6/6** | Tests the QA tooling itself |
| Visual AI audit | **Not run** | Requires a configured Gemini API key; deterministic screenshot capture was run instead |
| Live-web audit | **Not run** | Requires a deployed browser target; local `web-dist` was not deployed |
| Android/iOS build and device QA | **Not run** | No built APK/IPA exists in the checkout; no mobile device was available |

The top-level QA runner (`scripts/qa_gate.py`) was not run end-to-end on this Mac: its default Godot path is `/home/ubuntu/.local/bin/godot4` and it invokes Linux `xvfb-run` for rendered tests. I reproduced the component suites directly with the verified portable Godot binary. That portability gap is itself a finding.

### 1.3 Limits

- Warung was assessed statically. Its frame rate, touch feel, music quality, live-server behavior and screen-reader behavior were not observed.
- The visual comparison uses ART screenshots captured from the running project plus Warung's shipped logo and character art. A full side-by-side play session is still required for final art-direction sign-off.
- No game source was changed by this audit. The only additions are this report, its screenshots, and the previously created reverse-engineering artifacts.
- No proprietary Warung story, code, art, audio or data should be copied into ART. This audit uses Warung only as a benchmark for depth, production quality and release capability.

---

## 2. The existing benchmark is obsolete

The repository's current research document is explicitly a **Warung Life Simulator 1.2** teardown (`docs/research/2026-11-30-warung-life-teardown-and-gap.md`, lines 1–3). The supplied build is **2.0**, with a materially larger surface:

| Measure | Repo's 1.2 teardown | Actual Warung 2.0 | Drift |
|---|---:|---:|---:|
| Compiled scripts | 132 (line 24) | **191** | +45% |
| Minigames | 13 (line 40) | **20 playable entry scripts** (18 display titles) | +54% |
| Story/resident event entries | 34 (line 36) | **52** | +53% |
| Walkable areas | 9 (line 38) | **15** | +67% |
| Phone apps | 19 (line 42) | **21** | +11% |
| Audio files | 25 (line 44) | **124** (97 OGG + 27 WAV) | ~5× |
| English translations | 5,612 (line 74) | **8,967 entries** | +60% |
| Reported install/container size | ~296 MB install in v1.2 (version at line 12, install size at line 15) | **324.5 MB XAPK** | +10% |
| ABI | arm64 split documented | **armeabi-v7a (32-bit) only** in this XAPK | Different target |

**Consequence:** the repo's “CLOSED” gap-closure labels in that document prove closure against 1.2 only. They must not be used as proof against the 2.0 quality bar. A fresh, explicit 2.0 baseline should be linked from the project README and from every future planning document.

---

## 3. Side-by-side surface map

Counts are measured from the recovered Warung 2.0 data/scripts and the ART Godot source (table dumps run under Godot 4.7.2). “Production scripts” excludes tests.

| Surface | Warung Life Simulator 2.0 | ART Simulator now | Gap |
|---|---|---|---|
| Gameplay code | 184 game scripts, **94,753 lines** (191 compiled scripts total incl. addons/helpers, 95,275 lines) | **39 production GDScripts, 15,018 lines** | ~6.3× less code surface |
| Data tables | **17 JSON tables, 1.56 MB** (1.04 MB is the English translation table) | No external tables; content is embedded in GDScript | Harder to tune/localize; no data pipeline |
| Main story | **10 chapters** plus storyline events | **5 chapters + epilogue** | Half the chapter spine |
| Resident/event content | **52 events**; multi-stage arcs; 37 group-chat entries + 9 jokes | 8 household dilemmas, 4 neighbor quest arcs, 4 street incidents, 5 missions, 7 scheduled group messages | Much thinner event pipeline |
| Progression tiers | **10 levels** with rotating quality challenges | **5 career tiers** (XP 0/80/200/600/1400; pay ×0.85–3.0) | Half the visible tiers |
| Activities/minigames | **20 playable minigame entry scripts / 18 titles** | **6 chore types / 3 mini-loop archetypes**, one shift loop | About one-third of the variety |
| Goods and supplies | **37 goods** (32 physical + 5 services) | **4 supply-shop items** | Central shop depth is absent (genre difference, but depth gap is still real) |
| Upgrades/decor | 12 upgrades + 1 decoration | 8 kos upgrades + 4 decor items + 3 outfits (4 colorways each) | Fewer build-craft choices |
| Long-term goals | Wishlist of 5 big-ticket goals (house, motor, phone, sawah, hajj) | 4 wishlist items + 2 future investments | Shorter long-term ladder |
| Phone apps | **21** | **13** | 8 fewer apps |
| Named social cast | 20 residents + 13 customer archetypes + 14 named story characters | 14 neighbors + 5 employer profiles + 17 character styles, 3 agency rookies | Comparable headcount, far fewer interactive events |
| World | **15 walkable areas**, 27 dialogue markers | 3 core modes (home/street/shift) + 5 career-tier environments; 27 GLBs | Fewer explorable places; art is 3D |
| Audio | **97 OGG + 27 WAV = 124 files** | **0 audio files; 17 synthetic streams** verified by QA (22.05 kHz synth) | Large perceived-quality risk |
| English localization | **8,967-entry translation table** | ~**299 `_t(id, en)` call sites** in `main_game.gd` plus inline localized tables; bilingual parity is tested | Much less localizable text volume |
| Retention | 30-day reward calendar with two tracks, daily jobs, missions, events | 7-day streak rewards, 5-mission pool, 6 badges, daily login sync | Fewer long-tail hooks |
| Live backend | Supabase auth, cloud save, leaderboards, friend chat/duels, analytics, purchase verification, Play Integrity | **None**; local leaderboard only | Entire live-operations category missing |
| Monetization | Unity Ads + 5 IAP products + daily ad levers | **None** | Revenue/monetization category missing |
| Release package | Signed XAPK, Android-only 32-bit native split, live web services | Godot **web-dist** tracked; iOS export workflow; Android/iOS presets; no APK/IPA artifact in repo | Not release-complete |
| Automated tests | No test harness, QA scripts or CI evidence in the supplied artifact | **1,803 Godot assertions + 48 Vitest + 6 Python tests**, asset/UI/economy/fuzz/E2E checks | ART clearly ahead — protect this |

### 3.1 What the counts mean, and what they do not

The counts do not mean ART must copy Warung's shop inventory, story, names, art or 2.0 feature list. ART is a **different fantasy**: a live-in/day-worker career story about a housekeeper moving from a rented kos room to elite households. The correct target is **equivalent depth in maid-life terms**:

- Warung's 37 stock-keeping SKUs correspond to a deep maid-life catalog of supplies, tools, clothes, home upgrades and long-term household goals.
- Warung's 20 quick tactile games correspond to a broad set of tactile cleaning/cooking/laundry/errand mechanics, not to 20 copies of “scrub a bar.”
- Warung's 52 resident events correspond to employer, neighbor, family and street story events that can fire across a long career.
- Warung's live service is not mandatory if ART is a premium offline game—but that choice must be explicit, and the release-quality bar still applies to whichever model is chosen.

---

## 4. Quality-gate scorecard

| # | Gate | Verdict | Evidence and reason |
|---:|---|---|---|
| 1 | Core loop and progression design | **PASS** | Home/street/employer-shift loop, 5 tiers, employer trust/calls, chore economics, remittance, energy and housing are integrated and covered by 1,803 passing assertions. It is a real game loop, not a prototype. |
| 2 | Content breadth | **FAIL** | 5 chapters vs 10; 6 chores vs 20 playable minigames; 13 apps vs 21; 4 supplies vs 37 goods; 27 GLBs vs Warung's 57 + 5 glTF and larger ambient content. |
| 3 | Narrative, NPC and event depth | **FAIL** | 8 dilemmas + 4 quest arcs + 4 incidents vs 52 events and multiple multi-stage resident-story chains. The main story is 5 chapter cards, not 10 full chapters. |
| 4 | Activity/minigame variety | **FAIL** | Only 3 mini-loop archetypes (rhythm/scrub/align) across 6 chore types. Warung has 20 playable entry scripts and 18 distinct titles. |
| 5 | Visual art direction, staging and character polish | **PARTIAL** | Coherent warm cream/teak/green palette, nice 3D diorama and 27 GLBs. Captures show low-poly/stiff character presentation, exposed diorama edges, sparse street framing and repeated app icons. Preliminary; not a blind review. |
| 6 | Audio and feel | **FAIL** | No authored audio files. 17 synthesized streams provide useful feedback, but Warung ships 124 music/SFX assets. No voice-like barks, few music themes, no loudness/mix QA. |
| 7 | UX and mobile ergonomics | **PARTIAL** | 560-button/4-viewport layout test passes and 44 px controls are checked. Captures show modal/call-banner competing focus, duplicate icons and very small portrait HUD text. Desktop UX is stronger than portrait. |
| 8 | Accessibility and localization | **PARTIAL** | Bilingual ID/EN tests and LQA checks exist; contrast/UI checks exist. QA only requires 4.2 contrast below 16 px and 3.0 for buttons/large text despite docs claiming WCAG AA 4.5:1; LQA is red. Localized copy is ~299 call sites, not Warung's 8,967 entries. |
| 9 | Engineering quality and automated tests | **PASS** | 1,803 Godot assertions + 48 Vitest + 6 Python tests pass; pure core modules, deterministic seeds, smoke, asset and performance checks. This is well above what is evidenced in Warung. |
| 10 | QA gate and CI trust | **FAIL** | QA gate has a false-positive LQA failure; no QA/Android/web CI; QA commands assume Linux paths and `xvfb-run`; visual AI and live-web suites require credentials/targets and were not run. Latest plan docs claim 100% gate pass, contradicted by this run. |
| 11 | Performance and build footprint | **PASS** | Measured avg 11.2 ms (≈89 fps equivalent), p95 22.2 ms (≈45 fps equivalent), 193/650 draw calls, 124,494/350k primitives, 126.7/384 MB texture VRAM. Web PCK 73.9 MB under 95 MB budget. p95 is not a locked 60 fps and mobile hardware is unmeasured. |
| 12 | Live operations, monetization and analytics | **FAIL** | No accounts, cloud save, online ranking, analytics, ads, IAP, remote config, crash reporting or purchase verification. Warung has all of these plus Play Integrity/anti-cheat. Genre-independent if ART chooses premium offline, but the decision is undocumented. |
| 13 | Release readiness, compliance and licensing | **FAIL** | No APK/IPA artifact; no signed release build evidence; no store metadata, privacy policy, terms, content rating or age gate; CREDITS covers only Kenney furniture while 27 GLBs/447 PNGs etc. have no documented provenance. |
| 14 | Documentation and single source of truth | **FAIL** | 63 planning docs and no README; an obsolete Warung 1.2 research baseline; Godot plus a second TypeScript implementation with different names/orientation/build paths; stale “green gate” claims. |

---

## 5. Detailed findings

### 5.1 Core loop and systems — PASS

ART already has a legible life-sim loop:

1. Sleep/advance time, restore energy, receive passive income/rent consequences.
2. Work a shift at a household: 3–6 chores, timed mini-loops, tap boosts, employer calls and distraction penalties.
3. Receive a scored shift result with pay, tips, deductions, XP and employer trust effects.
4. Spend/remit money: rent, supplies, kos upgrades, wardrobe, family remittance, wishlist/investments.
5. Move through a 5-tier career ladder: kos room → kampung → perumahan 36 → perumahan 45 → cluster elite, with increasing pay multiplier (0.85/1.0/1.45/2.0/3.0), live-in rooms at the top tiers, and tier challenges.

Strong points:

- The career concept fits the requested maid-life progression and is more coherent than a shop-game reskin.
- The pure-logic core is testable: `ChoreEngine`, `MajukanCall`, `Economy`, `CareerTiers`, `WishlistStory`, `Progression`, etc.
- The emotional story (send money home, support younger sibling/school, own a motorbike) is directly tied to progression and spending.
- The game already has a complete first-session funnel: title/save → onboarding/character creator → home/staff room → guide → first shift → remittance.

What still limits the loop:

- **Shift repetition:** six chore types and three mini-loop shapes repeat across all tiers; the tier changes pay and scene scale but not enough activity vocabulary.
- **Content pacing risk:** the economy Monte Carlo reports median 2 days to the first Rp150,000 remittance for the modeled active worker; there is no measured D1/D7 pacing or late-game content-exhaustion metric. Five tiers and five chapter cards may be completed too quickly relative to Warung's ten chapters and 52 events.
- **Stakes:** Warung has rent, bankruptcy, daily fees, story deadlines and customer reputation plus a live-service meta; ART has rent/remittance/energy, but its fail and recovery states are thinner and not yet backed by long-tail events.

**Recommended bar:** keep the 5-tier career identity, but add enough tier-specific work, variation and social/narrative pressure that the player does not summarize the whole game as “the same six chores repeated for five houses.”

### 5.2 Content, narrative, NPCs and activities — FAIL

This is the largest player-facing gap.

**Narrative and events**

- Warung 2.0: 10 main chapters; 52 resident events; long multi-stage side arcs; 37 group-chat entries plus jokes; 20 residents; 13 customer archetypes; 14 named characters.
- ART: 5 chapter cards plus epilogue; 8 household dilemmas; 4 neighbor quest arcs; 4 street incidents; 5 missions; 7 scheduled group messages; 14 neighbors; 5 employer profiles.
- ART's neighbor-quest arcs, household dilemmas and incident events are real content, not filler. But there are far fewer events and almost no long-tail cast of households/workers beyond the five career profiles.
- The 5 chapter cards are short tier openings; Warung's chapter system carries per-chapter targets, deadlines, penalties, unlocks and multiple dialogue stages. ART has no equivalent editorially complete 10-chapter spine yet.

**Activities**

- Warung: 20 playable minigame entry scripts (18 titles), including change-making, packing, matching, fishing, ride-hailing driving, harvesting, fruit picking, QRIS checking, preman fighting, cleaning, laundry, dishwashing, and ranked/duel variants.
- ART: 6 chores × 3 mini-loop archetypes; the core interaction is one timed/boosted activity bar with rhythm/scrub/align variants. The implementation is polished enough to feel good once, but the variation is far below 20 activities.

**Catalog/systems**

- 4 consumable items in the supply shop, 8 kos upgrades, 4 decor items, 4 wishlist items, 2 future investments, 3 outfits. The economy runs, but players run out of meaningful purchases sooner than in Warung's 37-SKU shop.

**Apps**

- 13 apps vs 21. ART lacks Warung-scale equivalents for a full calendar, price/market helper, recipes/guide depth, inventory/tools, social graph, share card, or an online/meta app; some categories are represented by modals instead, so do not pad the count with empty screens.

### 5.3 Presentation, staging and UX — PARTIAL

#### Captured evidence

These are actual captures from the current Godot project at 1280×720 (and 390×844 for the mobile views), rendered with Godot 4.7.2/OpenGL3.

| Title | Onboarding |
|---|---|
| ![Title screen](images/title-desktop.png) | ![Onboarding](images/onboarding.png) |

| Home | Street |
|---|---|
| ![Home](images/home.png) | ![Street](images/street.png) |

| Shift | Guide modal |
|---|---|
| ![Shift](images/shift.png) | ![Guide modal](images/guide-modal.png) |

| Phone OS (desktop) | Phone OS (390×844) |
|---|---|
| ![Phone desktop](images/phone-desktop.png) | ![Phone mobile](images/phone-mobile.png) |

Additional captures: [walk pose](images/walk.png) and [mobile title](images/title-mobile.png).

**What works**

- The warm cream/teak/green palette is coherent and fits the cozy homekeeper fantasy.
- Typography and desktop HUD are crisp; the onboarding card, character preview, skin-tone choices and outfit palette are clearly laid out.
- The home room is the strongest screen: readable depth, furniture grouping, baked light/shadow and clear focal character.
- The phone OS is a strong idea and its desktop grid is immediately understandable; 13 apps are real entry points, not dead placeholders.
- The mobile layout does stack and remains operable; automated layout passes 4 viewports with 560 buttons checked.

**What does not meet a world-class bar yet**

- **Character fidelity:** the lead character reads as a low-detail, doll-like figure (simple face/hair, rigid A-pose hands, flat material response). Warung's shipped character illustrations are fully rendered, high-detail digital paintings. If ART keeps a stylized 3D look, it needs a deliberate, stronger art direction—not an “assistant-model placeholder” look. It does not need to copy Warung's 2D style.
- **Diorama staging:** in the street capture, the edge of the world is visible, the pavement occupies a large empty slab, and NPCs line up at the right frame edge. The shift capture also exposes an unfinished room-on-grass/stage edge. This reads as a diorama prototype rather than a composed game world. Better camera framing, backdrop coverage, lighting and set dressing are needed.
- **Icon differentiation:** several phone apps reuse the same icons (e.g. Reviews and Story, Calendar and Guide, Leaderboard and Daily Log). That hurts scanability and looks unfinished.
- **Modal hierarchy:** in the captured Guide state, the active phone-call strip remains bright and fully visible while the rest of the HUD/scene is dimmed behind the modal. It competes with the guide for attention; calls should be paused, suppressed, or visually subordinated while a blocking modal is open.
- **Portrait typography:** at 390×844, the HUD cluster becomes very small (the phone balance status is only 13 px at 1280×720 in code and is visibly tiny on the portrait capture). If 390×844 portrait is truly supported, the HUD needs a dedicated mobile layout. If the game is landscape-only, remove portrait from the supported claims and align the PWA manifest.
- **Branding:** the title screen uses a small plaque inside the menu card rather than a strong logo treatment. It is clear, but less iconic than Warung's dedicated logo; title/marketing art should be a deliberate brand pass.
- **Title/menu typography and spacing** are functional but sparse; the page has significant unused right-side visual space at desktop scale.

**Fairness note:** these are first-pass judgments from the captured states, not a full narrative/UX playthrough. The previous research doc's claim of “higher visual ceiling than painted 2.5D” is technically plausible, but a higher ceiling is not current polish. Warung's art assets are fully authored; ART's are not at that finish level yet.

### 5.4 Audio — FAIL

- Warung ships **124 audio assets** (97 OGG, 27 WAV) covering music, ambience, weather, animals, vehicles and many small object/character sound cues.
- ART has **zero audio files**. `audio_synth.gd` generates 20 `make_*` streams at 22.05 kHz; QA validates 17 of them as non-silent.
- Procedural synthesis is a smart size/licensing choice, and 17 streams is enough for a vertical slice. It is not enough for Warung-level atmosphere or long-session variety: there is no authored score, limited melodic variation, no recorded voice/character performance, and no evidence of loudness/mix QA or a device speaker/headphone check.
- The 1,803-assertion suite verifies waveforms exist and are non-silent, not that the music is pleasant, loops cleanly without clicks, sits under dialogue, or remains fresh after an hour.

**Recommended bar:** at least 5 distinct music themes (home, street, shift tiers, night/rain, menu), layered day/night/rain ambience, 50+ authored or deliberately synthesized foley/UI/world cues, and character vocal barks/expressive reactions. Target a total comparable to Warung's 124 audio assets (music + SFX; voice acting optional if not in scope). Add mix validation and device-headphone review.

### 5.5 Engineering, automated QA and CI — PASS with a red gate

**What is strong**

- 15,018 lines of production GDScript arranged into usable core modules plus scene code; typed GDScript, deterministic seeds, pure functions in core systems.
- 1,803 Godot assertions passed with 0 failures; 48 Vitest tests passed; 6 Python QA tests passed.
- Asset budget, GLB triangle counting, lightmap compression, PCK path-leak audit, texture VRAM and draw-call budgets are unusually mature for a small game.
- The QA code itself has synthetic negative tests (e.g. detecting bad lightmaps and low-contrast pairs), which is better than a hand-written “it works” checklist.
- The web PCK is 73.9 MB / 768 files and under the 95 MB budget; the main web export is 109 MB total.

**The gate is currently red**

- Failing suite: `suite_5_lqa` reports exactly one violation:
  `[id] Shows 'Rp 0' in pricing context instead of Gratis/Free: 'Rp 0'`.
- Root cause confirmed with a runtime diagnostic: the label is `_phone_os_bal`, the legitimate phone balance readout. The phone header is set at `godot/src/scenes/main_game.gd:5921`, and the QA sweep scans the whole phone overlay under the `shop` context at `godot/tests/qa_metrics.gd:700`. The LQA rule at `qa_metrics.gd:212` treats every `Rp 0` under a pricing-containing context as a price label.
- This means the red gate is a **QA-context false positive**, not an actual “free item says Rp 0” copy bug. It still blocks a truthful “all gates pass” claim until fixed.
- Suggested fix: classify visible labels by role/context (balance/status vs price), or exclude the phone status header from the price-context scan. Add a regression test showing a zero balance legitimately reads `Rp 0` on the shop screen while a zero-priced purchase item reads `Gratis`.

**Threshold drift from the documented standard**

- The master plan states WCAG AA contrast `≥ 4.5:1`.
- The real test requires only `3.0` for buttons (`qa_metrics.gd:93`) and labels at `fsize >= 16`, and `4.2` below 16 px (`qa_metrics.gd:119`). The measured worst ratio is `4.39`, which passes the implemented test but does not establish the claimed 4.5:1 standard for normal text.
- Fix the assertions or fix the requirement — do not leave the doc and the test using different standards.

**Runtime hygiene**

- The UI QA log emitted **17** `Condition "!is_inside_tree()" is true` / `grab_focus` errors. They were not treated as suite failures.
- Smoke, performance and capture runs emit exit-time ObjectDB/resource/texture leak warnings. These may be cleanup-only, but a release-quality gate should either fix them or explicitly baseline them with a rationale.

**CI gap**

- `.github/workflows/ios-build.yml` runs import + Godot TDD + a debug iOS export/PCK only. It does not run the QA gate, asset audit, Vitest, Python QA tests, web export, Android export, live-web check or visual capture.
- `qa_gate.py` defaults to `/home/ubuntu/.local/bin/godot4` (`scripts/qa_gate.py:43`) and calls `xvfb-run` (`:68`, `:102`). It is not portable to macOS/Windows contributors or a standard hosted runner without adjustment.
- The planning docs claim “1775+ assertions” and “12 QA suites 100% PASS, 0 violations” (e.g. `docs/plans/2026-12-03-spontaneous-street-incidents.md:79–80`). The assertion count is now better (1,803), but the second claim is not currently reproducible.

### 5.6 Performance and footprint — PASS with caveats

Measured on macOS, Godot 4.7.2, OpenGL3 windowed, 1280×720, dummy audio:

| Metric | Measured | Budget |
|---|---:|---:|
| Average frame time | **11.2 ms** (≈89 fps equivalent) | No explicit avg budget; passed |
| p95 frame time | **22.2 ms** (≈45 fps equivalent) | Not explicitly failed by the script; too high for locked 60 fps |
| Max draw calls | **193** | ≤650 |
| Max primitives | **124,494** | ≤350,000 |
| Texture VRAM | **126.7 MB** | ≤384 MB |

The test measures only 4 frames per stage over home, street and shift (12 frames total), so the p95 is effectively a worst-of-12 sample. It is a useful smoke-level performance check, not a robust mobile performance proof. A p95 above 16.7 ms means the current evidence does **not** support a blanket “60 FPS everywhere” claim. Add a longer run with frame pacing and at least one Android device profile.

Build footprint: tracked Godot web export is about **109 MB** (PCK 73.9 MB + WASM 39.5 MB + shell/worker), under Warung's 324.5 MB XAPK. No APK/IPA was built here, so Android binary size, startup time, memory and thermal behavior remain unknown. ART has a clear size advantage if it can keep this discipline through added content.

### 5.7 Live operations, monetization and analytics — FAIL vs Warung

Warung 2.0 includes:

- Supabase account/auth/link flows, cloud saves, leaderboards, asynchronous friend chat/duels and work-score boards;
- analytics with local queues/batching, daily summaries and feature-level counters;
- Unity Ads with rewarded and interstitial placements, GDPR-country handling and ad rewards, including upgrade discounts;
- Google Play Billing with five product IDs, purchase restoration/verification, and non-consumable entitlements;
- Play Integrity, version checks, HMAC-signed client payloads, anti-cheat/anti-tamper paths and support flows.

ART currently includes **none** of these: no HTTP client/backend calls, no billing, no ads, no analytics and no online rankings (the leaderboard is a local generated list). That is not inherently bad—an offline premium game avoids backend cost, privacy risk and client-key exposure. But if ART wants Warung-level live operations, it is an entire unfunded product track. If ART intends to stay premium/offline, that must be written into the product strategy and the quality bar should replace these features with equivalent offline services (cloud backup optional, robust export/import, share cards, achievement backups, etc.).

### 5.8 Release readiness, compliance and licensing — FAIL

- No `build/` directory and no APK/AAB/IPA in the checkout. Only the tracked Godot web export exists. The Android/iOS export presets are configured, and an iOS debug workflow exists, but there is no evidence of a signed release build.
- No root README, no privacy policy/terms file, no store listing assets or (age/content) rating documentation in the repo.
- `CREDITS.md` lists only the Kenney furniture kit for `public/models/*.glb`. The 27 GLBs, character textures, interiors, UI art, portraits, fonts and any generated assets in `godot/` have no complete provenance/ licence ledger. Before commercial distribution, every third-party asset needs a license record; generated assets need a tool/terms record and human review.
- The project has no in-app privacy/consent flow because it has no network services, but adding accounts/analytics/ads later will require consent, data-deletion and privacy-manifest work. Do not repeat Warung's client-side-secret mistake.
- A PWA manifest in the TypeScript half declares portrait orientation while the Godot project uses landscape; the product's target orientation and canonical app shell need a decision.

### 5.9 Maintainability, docs and single source of truth — FAIL

- Two implementations exist: the Godot game (source, tests, tracked `web-dist/`) and a TypeScript/Phaser/Three app (`src/`, `tests/`, Vite build, own PWA manifest). The TypeScript app has its own 48 tests and builds successfully, but it is not the Godot experience currently shown in `web-dist`. This doubles maintenance and invites feature drift.
- Root `package.json` is still named `art-simulator` and its build path produces the TypeScript `dist/`, while the actual web export is `web-dist/` generated by Godot. A newcomer cannot tell which build is shipped.
- `main_game.gd` is 6,768 lines—45% of production GDScript—and mixes scene setup, every modal, every phone app, HUD, saves, tutorial flow and capture harness. Core logic is relatively modular, but the presentation layer is one large change surface.
- 63 planning documents have accumulated under `docs/plans/`; many contain historical numbers and “closed” statements that no longer match the current repo. There is no README or single current plan index. The stale 1.2 Warung benchmark makes this more dangerous than ordinary doc drift.
- ART does **not** need to imitate Warung's 16,476-line `GameState` monolith or its lack of tests. Keep splitting UI out of gameplay logic and keep tests growing.

---

## 6. What ART already does better — protect these

1. **Automated verification:** 1,803 Godot assertions, 48 Vitest tests and 6 Python tests pass. No comparable suite is present in Warung's shipped artifact. Do not remove or weaken tests to rush content.
2. **Performance engineering:** draw-call, primitive and VRAM budgets are explicit and met; web PCK is under budget. This is a real advantage over Warung's 324.5 MB XAPK and 32-bit-only split.
3. **3D scene technology:** 27 GLBs, lightmaps, 3D characters, rooms and street dioramas give ART a different visual ceiling from Warung's painted/2.5D presentation. The implementation needs polish, not replacement.
4. **Bilingual QA and cultural specificity:** ID/EN twin surfaces are tested; prayer schedule, Ramadan/Eid, Indonesian housing tiers, remittance and local terminology are baked into systems rather than added as a skin.
5. **Coherent maid-life fantasy:** the story is not Warung's story with swapped nouns. Career tiers, live-in rooms, employer trust, chores and remittance form a distinct, internally coherent premise.
6. **Cleaner security posture:** no client-embedded backend secrets, no analytics/ad SDKs, no live-service attack surface. If ART chooses premium/offline, this is a user-trust selling point.
7. **Lower footprint:** web export is ~109 MB vs Warung's 324.5 MB XAPK; procedural audio/asset budgets are deliberate. Keep this only if it does not become an excuse for thin content or lack of variety.

**Do not copy Warung's liabilities:** 32-bit-only packaging, 324 MB install, missing tests, monolithic state, client-embedded security material, or dense third-party SDK exposure. Do not copy its proprietary content, names, story, art, music or data.

---

## 7. The quality floor ART should target

Set these as **floors, not ceilings**. Where Warung supplies no measurable evidence (tests, p95, accessibility), use the absolute quality bar shown. Every gate must pass; an average score must not hide a miss.

| Area | Target floor | Current | Status / action |
|---|---|---|---|
| Main story | ≥10 chapters + epilogue, each with real dialogue/decisions, not a one-paragraph card | 5 + epilogue | Add 5 chapters with new households, conflicts, choices, consequences and rewards |
| Resident/event content | ≥52 comparable event entries; include multi-stage arcs and repeatable ambient events | 8 dilemmas + 4 incidents + 4 quest arcs | Add ~30+ event entries and deepen arcs |
| Activities | ≥20 playable entry points; ≥10 distinct mechanics | 6 chores × 3 mini-loop shapes | Add 10+ distinct tactile mechanics and tie them to jobs, tiers, streets and events |
| Apps | ≥21 useful app surfaces; all must open real functionality | 13 | Add 8+ substantive apps (tools/inventory, recipes, contracts, calendar/reminders, skills, achievements, profile/share, etc.) |
| Career progression | 10 visible milestones or equivalent sub-tiers with distinct challenges/rewards | 5 tiers | Add 5 milestones/sub-tiers with new work and scenes |
| Supplies/tools/upgrades | Equivalent depth to 37 goods + 12 upgrades + 5 wishlist goals: at least 25–30 tools/consumables, 15 upgrades, 10 long-term goals | 4 supplies, 8 kos upgrades, 4 decor, 4 wishlist, 2 investments | Expand catalog and give each item a real use |
| Named cast | ≥25 named neighbors/employers/regulars with schedules, dialogue and story hooks | 14 neighbors + 5 employers | Add 6+ employer/household profiles and more regulars (careful with scope/quality) |
| World | 8–10 distinct explorable environments plus interiors/tier variants; each with purposeful content | 3 core modes + 5 tier contexts | Add varied, purposeful places—not empty mileage |
| Audio | ≥124 audio assets or equivalent authored cues; ≥5 music themes, layered ambience, 50+ foley/UI cues, character reactions | 0 files / 17 synth streams | Build an audio production plan; keep procedural where it is genuinely good |
| English/localization | Equal bilingual completeness at equal content volume; target ≥8,967 localizable EN entries once content matches | ~299 `_t` call sites | Content expansion + external translation tables + LQA |
| Automated QA | ≥ current 1,803 Godot + 48 Vitest + 6 Python passes; all 12 suite categories green | 1,803 + 48 + 6 pass; LQA false positive; 2 suites unrun | Fix false positive, make suite portable, add CI, run all suites |
| Accessibility | 0 touch targets <44 px, 0 overlaps; WCAG AA normal text ≥4.5:1 (3:1 only for large text); 0 clipped/overflowing text | Layout passes; contrast test uses 3.0/4.2 thresholds; LQA red | Tighten tests, fix failures, add screen reader/color-independent checks |
| Performance | avg ≤11.2 ms and p95 ≤16.7 ms at 1280×720 reference; target-device Android p95 ≤16.7 ms; ≤650 draws, ≤350k prims, ≤384 MB VRAM | avg 11.2 ms, p95 22.2 ms; budget pass | Optimize spikes; add real-device test; longer sample |
| Build footprint | Web PCK ≤95 MB; signed Android release built and measured; ideally ≤126 MB, no worse than Warung's 324.5 MB | Web PCK 73.9 MB; no APK | Export and measure Android; keep budgets |
| Live-ops/release | Choose model. If F2P/live-service: Warung-parity accounts/cloud/social/analytics/IAP/ads/security, or explicitly better. If premium: offline-first with optional backup, privacy and export/import. Then: signed stores, privacy policy, terms, ratings, license ledger | None | Decide model; build release track and compliance |

### 7.1 How to measure ARTs own “quality” beyond Warung

Warung offers no benchmark for test automation, p95 frame time, accessibility assertions or localization QA, so add these absolute measures to the parity scorecard:

- **Player experience:** tutorial completion, time-to-first-shift, time-to-first-remittance, chapter completion distribution, D1/D7 return, session length, number of shifts before content exhaustion.
- **Stability:** crash-free sessions, error-free startup, 0 test failures, 0 leaked resources at exit, 0 `grab_focus`/not-in-tree errors.
- **Readability:** measured text sizes on supported mobile viewports, no clipped labels, 4.5:1 normal-text contrast, and no UI overlap with active modal/dialogue states.
- **Content cadence:** new meaningful choice/event or upgrade per session across the first 7 days and beyond.
- **Audio quality:** loudness targets, seamless loop test, device/headphone check, and no SFX clipping on rapid repeat.
- **Store/regulatory readiness:** privacy policy, data safety, account deletion, consent, asset licences, content rating and store screenshots all complete before submission.

---

## 8. Prioritized plan

### P0 — Restore trust before adding features

| Item | Work | Acceptance |
|---|---|---|
| P0.1 | Fix LQA context for phone status/balance labels and correct the WCAG thresholds to the documented 4.5/3.0 standards. | UI QA is fully green; a zero balance passes; a genuinely free price must read `Gratis`/`Free`; contrast tests match the written standard. |
| P0.2 | Make `qa_gate.py` portable (env-configured Godot, platform-specific rendered mode) and run the QA gate + tests in CI for every PR. | CI fails on any red suite; no `/home/ubuntu`/hard-coded `xvfb-run` dependency; logs are uploaded. |
| P0.3 | Fix runtime hygiene: `grab_focus`/not-in-tree errors, exit leaks, phone-call banner under modals, duplicate icons. | Clean logs on smoke/perf/capture; screenshot review shows correct focus layering; unique icon per app. |
| P0.4 | Make Godot canonical and document it. Decide what the TS implementation is (archive, prototype, or separate web SKU). Add a root README and one product-name/orientation/build matrix. | A new contributor can build and run the shipped game in one pass; old research doc is marked superseded; no conflicting PWA orientation. |
| P0.5 | Add an asset provenance ledger for every Godot art/audio/font/model asset. | Every distributed asset has source/licence; CREDITS is complete; no unknown third-party material in release. |

### P1 — Close player-facing content gaps

Recommended order (each should ship as a tested content slice, not a bulk dump):

1. **Story and chapters:** 5 → 10 chapters + epilogue; new household tier or sub-tier with a distinct employer, home, conflict, choice and reward. Add every chapter to the storybook, phone, save, chapter-completion and replay tests.
2. **Event system:** 16 event systems → 52+ comparable event entries. Add at least 8 multi-stage arcs (family, employer, neighbors, street, romance/friendship if appropriate) with branching/choice state and consequences.
3. **Activities:** 3 mini-loop archetypes / 6 chores → 20 playable entry points and ≥10 distinct mechanics. Examples for a maid-life game: stain removal, folding order, cooking timing, dish stacking, plant care, laundry sorting, child/pet care minigames, grocery/errand route, budgeting/change challenge, household puzzle. Avoid copying Warung's specific games/art/text.
4. **Catalog and progression:** 4 supplies → 25+; 8 upgrades → 15+; 4 wishlist + 2 investments → 10+ long-term goals; add a tier progression step with unique challenge, pay and housing consequence.
5. **Apps and social surfaces:** 13 → 21 useful apps; add employer contracts/household profiles, calendar/reminders, recipes/tools, skill progression, achievements, share card, and a richer neighbor/regular cast.
6. **Localization:** introduce a data-backed translation table as content grows; do not let inline `_t()` calls become a hardcoded parallel content database. Keep ID/EN parity green at every step.

### P2 — Production values: visual and audio

1. Run a **blind screen-by-screen visual review** of all 13 surfaces on 1280×720 and 390×844, scored on visual polish, UI/UX and cultural fit. The repo's master plan already defines this; make it actually run on every release.
2. Fix the visible preview blockers first: diorama edges, street camera staging, empty background slabs, NPC clustering, title logo prominence, duplicate icons, call/modal layering, portrait HUD size.
3. Improve character presentation: face/hair/hand detail, material response, idle/walk/emote animation variety, outfit gradients/tier identity. Either commit to a stylized low-poly art direction with excellent silhouettes/lighting, or raise fidelity. Do not straddle the line.
4. Produce an audio set that matches Warung's variety (music themes, ambience, foley, character reactions). Add mix QA and a quick loop/click test.
5. Add screenshot regressions and a small human playtest panel; automated pixel checks are not a substitute for player judgment.

### P3 — Release and live-operations track

1. **Decision:** free-to-play/live service or premium/offline. Write it down with a one-page product brief.
2. If live-service: accounts/cloud saves, online leaderboards, friend/social features, analytics, ads/IAP or equivalent monetization, purchase verification, anti-cheat, remote config, crash reporting, privacy/consent/account deletion. Never embed shared secrets client-side.
3. If premium/offline: focus on offline-first saves/export, optional cloud backup, share cards, achievements and an honest privacy statement. Do not add ads/IAP just to match Warung.
4. Build and sign Android AAB/APK + iOS archive; measure install size, startup, memory and frame pacing on devices. Keep web PWA as a marketing/demo channel only if the canonical stack is clear.
5. Complete release compliance: privacy policy, terms, content/age rating, data safety, licences, store copy/screenshots, support and account deletion paths.

---

## 9. Immediate next sprint (recommended)

If only one sprint is available, do **P0 only** and finish with a trustworthy baseline:

- [ ] Fix the LQA false positive and WCAG threshold mismatch.
- [ ] Make QA gate portable and run it + TDD + smoke + Vitest + Python tests in CI.
- [ ] Fix `grab_focus` errors, exit leaks and modal/call layering.
- [ ] Give every phone app a unique icon.
- [ ] Add root README and a single canonical build path; mark the 1.2 research doc superseded.
- [ ] Add asset licence ledger.
- [ ] Re-capture all 13 screens and save a baseline.

**Exit criteria:** CI green on every gate; no known runtime warnings; one reproducible build; one current benchmark; every asset licensed; next content plan sized against the 2.0 floors above.

Do not start P1 until P0.1–P0.5 are complete; otherwise content will be built on a benchmark and release gate that still mislead the team.

---

## 10. Decisions needed from the product owner

1. **Business model:** free-to-play live service (needs Warung-parity backend/monetization) or premium offline (an explicit, defensible difference)? This changes the scope of the largest missing track.
2. **Canonical implementation:** Godot only, or both Godot and the TypeScript app as separate products? If TypeScript is not shipping, archive it to stop drift.
3. **Orientation:** is 390×844 portrait a real supported target? The Godot project is configured landscape, while the TypeScript PWA says portrait. Decide, then fix HUD typography or remove portrait claims.
4. **Content ceiling:** is the target “Warung 2.0 parity in every count” or “genre-appropriate equivalent depth”? The report recommends equivalent depth with the floors in §7; exact counts should not be padded with low-value content.
5. **Art direction:** stylized low-poly 3D with stronger composition, or higher-fidelity 3D? The current build is between those identities; a deliberate choice is needed before further character/art spend.

---

## Appendix A — Reproducing this audit

```bash
# From the repo root
npm ci --ignore-scripts --no-audit --no-fund
npm test -- --reporter=dot
npm run build
python3 -m unittest tests/test_qa_gate.py
python3 - <<'PY'
from scripts.qa_assets_audit import audit_project
r = audit_project('.')
print(r['passed'], r['violations'])
PY
```

Godot 4.7.2 portable (the release used for this audit):

```bash
export BIN=/path/to/Godot_v4.7.2-stable_macos/Godot.app/Contents/MacOS/Godot
export HOME=/tmp/art-quality-audit/godot/home
mkdir -p "$HOME/tmp"

"$BIN" --headless --path godot --import
"$BIN" --headless --path godot --script res://tests/run_tests.gd
"$BIN" --headless --path godot -- --smoke-test
"$BIN" --headless --path godot --script res://tests/run_qa_metrics.gd -- --ui-only
"$BIN" --path godot --rendering-driver opengl3 --audio-driver Dummy \
  --resolution 1280x720 --script res://tests/run_qa_metrics.gd -- --perf-only
"$BIN" --path godot --rendering-driver opengl3 --audio-driver Dummy \
  --resolution 1280x720 --script res://tests/capture_qa_scenes.gd \
  -- --out /tmp/art-quality-audit/qa_vision
```

Key measured outputs:

- `GODOT TDD RESULT: 1803 passed, 0 failed`
- UI suite: 6 pass, 1 fail (`suite_5_lqa`, one false-positive `Rp 0`)
- Performance: `avg_ms=11.2`, `p95_ms=22.2`, `max_draw_calls=193`, `max_primitives=124494`, `texture_mem_mb=126.7`
- Assets: 27 GLBs, max 198,060 triangles, PCK 73,919,800 bytes / 768 files
- Vitest: 48/48; Python QA unit tests: 6/6

For the Warung 2.0 evidence trail, see [`warung-life-re/REPORT.md`](../../../warung-life-re/REPORT.md) and the REA Evidence bundles in `.rea-warung-life/evidence/`.

---

*Prepared as a clean-room quality audit. No Warung assets, story, code, or data were added to ART Simulator.*
