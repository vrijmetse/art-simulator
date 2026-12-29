# Product boundaries — ART Simulator

**Purpose:** keep ART Simulator unmistakably an **ART / Asisten Rumah Tangga** game while using Warung Life Simulator 2.0 only as a comparison floor. This document is binding on feature proposals, art, story, code, tests and release work.

## 1. The product is ART

- ART Simulator is an Indonesian homekeeper life-sim: the player is an **Asisten Rumah Tangga**, building a domestic-work career from a rented kos room through employer trust, chores, shifts, budgeting, remittance and neighborhood relationships.
- The player fantasy, story, cast, Indonesian household rhythm and art direction belong to ART. Every new system must make sense from the homekeeper's point of view.
- Canonical implementation: **one Godot 4.7.2 project** in `godot/`. The TypeScript/Phaser/Three code is a legacy prototype outside the release path.
- Primary presentation: **1280×720 landscape**. Portrait and other sizes are responsive fallbacks.

## 2. Warung Life Simulator is the benchmark, not the blueprint

Warung Life Simulator 2.0 is the independent baseline used to measure where ART is weaker and to set quality floors. It is **not** a feature catalogue to clone and **not** the product identity.

- Do not copy Warung art, audio, story, names, code, data tables, UI screens, credentials or implementation details.
- Do not turn ART into a warung-management simulation.
- Do not add a feature merely because the benchmark has it. Translate the underlying quality bar into ART's own fantasy and systems.
- ART's ambition is a flagship **10×–100×** experience on measurable and felt quality, not parity with the benchmark.

## 3. Warung Bu Tini is an original ART place

The seventh walkable area, **Warung Bu Tini**, is an in-world neighborhood shop already present in ART's own material:

- ART's RT group chat;
- the Pasar Pagi vendor roster;
- the phone Debt Ledger and emergency-loan copy;
- the supply catalogue used by ART's phone.

It exists so ART can run a **customer-side household errand**:

1. buy packaged household goods for cash, immediately;
2. take one rice pack per day on **kasbon** (goods credit) when money is tight, with no cash advance;
3. pay down her own shared debt ledger, including the existing emergency loan, at the counter;
4. hear Bu Tini's original shop lines and Ramadhan/Lebaran lines.

It is explicitly **not** a shop-management loop. There is no restocking, serving customers, shop upgrades, shop profit, pricing game or business simulation. ART remains the protagonist and the homekeeper.

The new geometry in `warung_bu_tini_stage.gd` is built from project primitives on the shared house shell. No Warung Life Simulator asset or data was used.

## 4. Scope test for new ideas

Before adding a feature, ask:

1. Does it deepen ART's domestic-worker / household life, relationships or community?
2. Is it authored from ART's own story and art rather than copied from a benchmark?
3. Does the player still play **ART**, not a shopkeeper or business owner?
4. Can it be tested, captured and handed off with evidence?
5. Does it preserve the existing tests and the single Godot release path?

If the answer to 1–3 is weak, cut or reframe the idea. If it starts reading like a shop-management game, it has crossed the boundary.

## 5. Evidence and human validation

- Automated tests, gate results and captures are necessary but not sufficient.
- The final gate includes **human playtest, physical-controller, human audio listening, physical Android device and blind visual review**. These are open and must not be inferred from automation.
- Never claim the overall objective is complete without that evidence.

## 6. Provenance

## 7. Posyandu Melati health content

Posyandu Melati is an original, fictional neighborhood health-post activity. Its thirty rotating child records and five bilingual notes are project-authored, illustrative and offline; they are **not medical advice or real child data**. Do not add diagnosis, treatment, real health records or clinical claims without qualified review. Human, cultural and health-copy review remains open along with the still-missing human validation of the area and growth board.

Third-party and generated-asset credits live in [`CREDITS.md`](../CREDITS.md). The [release provenance ledger](release/ASSET_PROVENANCE_LEDGER.md) inventories all release source assets; **all 823 are cleared, with zero unresolved entries and no open provenance blockers**, the font notices are packaged, and all seven character clips are project-authored. New features must preserve the original-art claim and record any new third-party dependency before distribution; legal review of the evidence is still required.
