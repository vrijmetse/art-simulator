# Screen-by-Screen Review-Refine Master Architecture Plan

**Goal:** Establish an exhaustive, automated, multi-angle review-and-refine pipeline across all 13 distinct screens and surfaces in *ART Simulator (Cozy Homekeeper)* to ensure world-class visual polish, mobile ergonomics, 60 FPS performance, and authentic Indonesian cultural immersion.

---

## 1. Surface Inventory (The 13 Screens)

| # | Screen / Surface | Key Elements & Responsibilities |
|:---|:---|:---|
| **S01** | **Title & Save Slot Manager** | Logo, backdrop diorama, Slot 1–3 picker, GFX/settings launcher, play button |
| **S02** | **Onboarding & Character Creator** | Name input, Hijab/Cepol starter style, skin tone slider, outfit color palette |
| **S03** | **Home Mode (Kamar Kos / ART Room)** | 3D diorama framing, bed (sleep), prayer mat, herbal pots, decor items, room door |
| **S04** | **Street Mode (Gang Kampung RT 04)** | Street diorama, 4 street NPCs, traffic, puddles, rongsok spot, village pulse ticker |
| **S05** | **Shift Mode (Rumah Majikan)** | Employer house diorama, roaming employer NPC, 6 chore hotspots, employer mood bar |
| **S06** | **Chore Mini-Loop HUD** | Interactive cleaning bar, speed tap button, progress fill, micro-cam punch, SFX |
| **S07** | **Shift Scorecard & Review Modal** | 1–5 star rating, base pay + tips + bonus breakdown, employer feedback quote |
| **S08** | **Phone OS: Hub & System Grid** | 13-app grid (3-column mobile responsive), top status bar (battery, time, signal) |
| **S09** | **Phone OS: Financial & Career Apps** | `bank` (savings, transfer), `debt` (kasbon ledger), `missions`, `leaderboard` |
| **S10** | **Phone OS: Social & Community Apps** | `chat` (RT 04 Group feed + Direct tab with Citizen Affinity Book), `story`, `guide` |
| **S11** | **Phone OS: Lifestyle & Schedule Apps** | `shop` (upgrades & tools), `map` (neighborhood area), `calendar`, `reviews` |
| **S12** | **Wardrobe & Kos Upgrade Modals** | Outfit wardrobe preview, Kos decor/appliance cards, purchase actions |
| **S13** | **Social Modals (Quests, Rent, Share Card)** | Staged neighbor quests, Ibu Melati rent reminder, procedural 512x640 share card |

---

## 2. Multi-Perspective Review Matrix & Composite Scoring Formula

### 2.1 The 3 Specialized Review Angles
1. **Visual Polish & 3D Diorama Framing (Visual Auditor, Weight: 40%):**
   - Palette harmony, lighting vibrance, shadow/contrast, 3D camera diorama framing ($38^\circ - 42^\circ$), zero clipping/z-fighting.
2. **UI/UX & Mobile Touch Ergonomics (UX Auditor, Weight: 35%):**
   - Touch targets $\ge 44 \times 44$ px, WCAG AA contrast ratio $\ge 4.5:1$, mobile viewport responsiveness on $390 \times 844$ (iPhone portrait) + desktop $1280 \times 720$, micro-cam punch and audio click feedback, non-blocking modal safe transitions.
3. **Cultural Authenticity & Bilingual Parity (Culture/LQA Auditor, Weight: 25%):**
   - 100% warm, authentic Indonesian terminology (*"uang jajan", "kasbon", "arisan", "gotong royong"* — no cold corporate jargon), zero mixed-language surfaces, 100% translation key parity in `i18n.gd`.

### 2.2 Composite Score Formula (Target $\ge 8.5 / 10$)
A screen passes ONLY IF:
1. **Automated QA Prerequisite:** **0 violations** in `qa_metrics.gd` (touch targets $< 44$px = 0, contrast violations = 0, text overflows = 0, untranslated keys = 0).
2. **Weighted Review Score:**
   $$\text{Final Score} = (0.40 \times S_{\text{Visual}}) + (0.35 \times S_{\text{UX}}) + (0.25 \times S_{\text{Culture}}) \ge 8.5$$
   If Final Score $< 8.5$, it triggers the **Variant Spike (3+ options)** and **Refine Loop** before progressing.

---

## 3. Dependency-Aware Execution Sequence

To maximize immediate player-facing value and respect state dependencies:

### Phase 1: Core Player Funnel & Shift Gameplay Loop
1. **S01 — Title & Save Slot Manager:** First impression, slot selection (1-3), audio/GFX settings.
2. **S02 — Onboarding & Character Creator:** Player name, Hijab/Cepol starter style, skin/outfit tone.
3. **S03 — Home Mode (Kamar Kos / ART Room):** Room diorama, bed sleep, prayer mat, herbal pots, room door.
4. **S05 — Shift Mode (Rumah Majikan):** Employer house diorama, employer NPC, 6 chore hotspots.
5. **S06 — Chore Mini-Loop HUD:** Interactive cleaning bar, speed tap, progress fill, juice/punch.
6. **S07 — Shift Scorecard & Review Modal:** Stars rating, wages + tips + bonus math, employer review.
7. **S04 — Street Mode (Gang Kampung RT 04):** Street diorama, 4 NPCs, traffic, puddles, rongsok spot, village pulse ticker.

### Phase 2: Phone OS Ecosystem (Unified Audit)
8. **S08 — Phone OS: Hub Grid & Status Bar:** 3-column responsive layout, battery/clock/signal.
9. **S09 — Phone OS: Financial & Career Apps:** `bank`, `debt`, `missions`, `leaderboard`.
10. **S10 — Phone OS: Social & Community Apps:** `chat` (RT 04 Group + Direct Affinity Book), `story`, `guide`.
11. **S11 — Phone OS: Lifestyle & Schedule Apps:** `shop`, `map`, `calendar`, `reviews`.

### Phase 3: Meta Modals & Social Sharing
12. **S12 — Wardrobe & Kos Upgrade Modals:** Try-on wardrobe, kos appliances and perks.
13. **S13 — Social Modals (Quests, Rent, Share Card):** Staged neighbor quests, rent reminder, procedural 512x640 share card.

---

## 4. Automated Vision Capture Engine (`godot/tests/capture_qa_scenes.gd`)

We extend `capture_qa_scenes.gd` with deterministic state injection hooks:
- Captures BOTH **$1280 \times 720$** (desktop) AND **$390 \times 844$** (mobile portrait).
- Programmatically triggers modals and apps (`_open_shift_summary()`, `_open_phone_os("chat")`, `_open_share_card_modal()`, etc.) so all 13 screens have high-resolution vision artifacts auto-generated in `/tmp/qa_screens/`.

---

## 5. Invariants & Guard Rails
1. **Automated QA Never Broken:** Each screen refinement must pass `1775+` TDD assertions and the full QA scorecard (`scripts/qa_gate.py`).
2. **Pre-Commit Code Review:** Every screen refinement undergoes Stage 4 adversarial subagent review before committing to `main`.
3. **Live Deployment Verification:** Deploy to Coolify and verify against live URL `https://game.shr.co.id`.
