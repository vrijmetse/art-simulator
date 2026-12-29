# Human validation kit — ART Simulator

**Status:** ready to run, **not yet run**. This kit enables Gate 15; it does not satisfy it. Gate 15 remains **FAIL** until real people complete the sessions, findings are triaged and the results are recorded here or in a successor.

**Prepared:** 2026-12-29, Round 38; refreshed Round 39 for the imported-OGG Android audio build, Round 40 for the touch-scroll fix, Round 41 for the refreshed Web build, Round 42 for the iOS development archive, Round 43 for Kantor Agensi ART, Round 44 for Surat dari Kampung, Round 45 for the reference public deletion page, Round 46 for Text & UI Size plus rebuilt Android/Web/iOS artifacts, Round 47 for the release provenance ledger, Round 48 for packaging the font notices, Round 49 for project-authored character motion, Round 50 for Posyandu Melati and Round 52 for screen-reader semantics, the opt-in narrator and OS reduce-motion support. **Product under test:** the ART Simulator working tree, current Android debug build, current Web build and current (not yet installed) iOS **r23** development archive. **Benchmark boundary:** Warung Life Simulator 2.0 is a comparison floor only; see [PRODUCT_BOUNDARIES.md](../PRODUCT_BOUNDARIES.md).

## 1. What the automated gate already covers

The offline gate proves deterministic engineering facts, not felt quality:

- 2,890 Godot assertions, 11/11 offline suites and 12/12 with the final local Web-enabled run, Vitest 48, Python 23, live-ops 25 and headless smoke.
- UI layout, WCAG contrast and ID/EN LQA across four viewports, plus two 130% large-text layout passes (576 controls) at desktop and portrait, and the accessibility/narration TDD block.
- Ten staged performance measurements, 51 deterministic captures, a 138-stream generated-audio audit and 138 imported OGG bank assets.
- Current parity scorecard: **6 PASS / 7 PARTIAL / 2 FAIL** across 15 gates. Gates 13 and 15 remain open.

It does **not** prove movement feel, camera comfort, readability by a tired human, controller ergonomics, audio mix, subjective art quality, fun, retention or real-device behavior. Do not infer those results.

## 2. Build under test

| Item | Value |
|---|---|
| Android debug APK | `build/art-simulator-debug.apk` |
| Android version | 1.6.0 / versionCode 16 |
| Android build date | 2026-12-29 |
| Android SHA-256 | `a310cdece0e4fc25d5c54436ea54cb44ee7c41ce13aef3a87093ae58c2c267a2` |
| Android signing | Godot debug certificate, same as the earlier test builds — internal testing only, never distribute |
| Emulator smoke device | Cached AVD `art_r38`, 1280×720, Android 16 (API 36), arm64. Round 52 build: launch, imported-OGG log, Settings, **Bacakan UI: Mati** enabled with Google TTS, toggled to **Aktif**, saved `read_aloud=true` survived force-stop, original save restored. Round 50 remains the evidence for the nine-place map, Posyandu Melati, the Papan Tumbuh board and a saved perfect record (+4 XP / +3 mood); Round 49 for project-authored Idle motion; Round 46 for body-swipe, Text & UI Size 100→130% and restart persistence. Round 44 remains map/office/phone-swipe/Surat Kampung evidence and Round 40 the clean-AVD onboarding/settings/touch evidence |
| Desktop | Run the working tree with Godot 4.7.2 using the commands in [WORK_HANDOFF.md](../WORK_HANDOFF.md) |
| iOS (current archive) | r23 development archive built and codesign-verified 29 December from the current tree; includes the accessibility/narration slice, Posyandu Melati, the project-authored character motion and the packaged licence notices; **not installed or launched**. Simulator blocked by the x86_64-only template slice. After installing on a physical iPhone, use it for current-feature validation; see [IOS_BUILD_EVIDENCE.md](IOS_BUILD_EVIDENCE.md) |
| iOS (installed pack) | The r15 pack (1.6.0/16) on the physical iPhone predates the 28–29 December additions; do not use it for current-feature validation |
| Web | Tracked `web-dist/` refreshed 29 December from the Round 52 tree (906 files, accessibility/narration, Posyandu Melati, project-authored character motion and notices included); final Web-enabled gate 12/12. Browser screen-reader exposure and browser TTS were not validated; treat TTS availability there as NOT TESTED until a real browser is checked. The Round 46 bundle run opened Settings, cycled Text & UI Size to 130% and confirmed reload persistence with zero console errors. Earlier bundles covered title → onboarding → home → phone grid → Surat Kampung and map → office; not production-deployed. See [WEB_BUILD_EVIDENCE.md](WEB_BUILD_EVIDENCE.md) |

### Android audio path in this build

Godot 4.7.2 has a confirmed Android crash in generated in-memory WAV playback (AudioTrack/OpenSL SIGSEGV; upstream issue [#126555](https://github.com/godotengine/godot/issues/126555)). ART now routes Android to an imported OGG bank of all 138 streams; the old temporary mute and its Settings lockout are removed. The debug build logs `[ART audio] backend=imported_ogg imported_bank_assets=138`, and the Round 40 clean-AVD run reached home, map, Warung Bu Tini and normal audio toggles with no fatal signal, and the Round 46, Round 49 and Round 50 builds logged the same imported bank at launch with no fatal/script errors. Android audio is therefore **available to listen to**, but **human listening and physical-device audio validation are still not recorded**. The emulator's active output track does not prove mix quality or audible correctness.

### Other known test-build limitations

- Debug signing only; not a Play Store or production artifact.
- Emulator uses SwiftShader, so frame rate is not a performance result.
- The installed iOS pack (r15) is stale; the current r23 archive has not been installed.
- In-game legal entity/contact placeholders, store console and production services remain separate Gate 13/12 work.
- Android body-swipe list scrolling is fixed; the Round 46 build and Round 40 clean-AVD runs verified it (30 px deadzone plus drag pass-through). Physical-touch confirmation is still required.

### Install / reset (Android)

```bash
adb install -r build/art-simulator-debug.apk
# Fresh-run only:
adb shell pm clear id.co.shr.artsimulator
adb shell am start -n id.co.shr.artsimulator/com.godot.game.GodotAppLauncher
```

Use `build/art-simulator-debug.apk.sha256` to confirm the hash. Never install over a production build on a personal phone without backing up its data.

## 3. Participants and roles

- At least **three first-time testers** who did not build the feature; at least **one** on a physical Android phone and **one** on desktop. Physical-controller, audio, and blind-visual checks may be performed by separate participants.
- A facilitator/observer runs the session, records timestamps, and does not explain intended behavior before the tester tries it.
- Participants consent to notes/recording. Do not collect unnecessary personal data; use initials in results. No passwords or account tokens in screenshots.

## 4. Session plan

### Session A — First-contact core session (30–40 minutes, no coaching)

Goal: can a new player understand and enjoy the ART fantasy without the developer in the room?

1. Cold launch. Read the title; start a new game and create a character.
2. Complete onboarding and reach the home scene.
3. Look around, open the phone, read the task/short explanation, and start a shift.
4. Finish at least two chores and the shift. Observe pay/XP/mood feedback.
5. Use the Neighborhood map; identify the nine areas, including Posyandu Melati, and return home.
6. Open the Emote wheel and try one pose.
7. Debrief: what did ART feel like she does for work? What was confusing, tiring or delightful?

If the participant is stuck for more than 90 seconds, note the task and location, then offer the minimum hint. Record that a hint was needed.

### Session B — Systems and world session (60–75 minutes)

The participant is allowed to use their own save or continue after Session A. A facilitator may seed a day-11 or day-16 save for seasonal checks only if that is recorded in the result.

1. Complete a shift and check the earnings feedback.
2. Visit Pasar Pagi; buy one item and read the stock/special state.
3. Read a notice and inspect Kas Warga at Balai Warga. Do **not** require a donation if funds are low.
4. Visit Taman Bibit; plant one crop if affordable and water a bed if the daily state allows.
5. Find **Warung Bu Tini** from the street or map. Confirm whether it reads as **ART buying household goods**, not managing a shop.
6. Buy one shelf item with cash. Confirm the balance and energy/mood feedback make sense.
7. Take the Nasi Bungkus kasbon. Confirm: no cash is added, the debt appears, and the daily claim is clear.
8. Pay the debt at the counter. Check the balance, XP feedback and paid row.
9. Open Settings, confirm the SFX/BGM toggles work on this build, and test language switching and Reduce Camera Motion.
10. Visit **Kantor Agensi ART** from the map. Read the active tier, next certification and today's tip; use **Konsultasi Karier** once. Confirm the XP/mood change and that the button says it was already done today.
11. Open **Surat Kampung** on the phone. If Kirim Kampung is complete, read the latest letter and send one reply; confirm the family response, the selected reply and the mood change. If the remittance goal is incomplete, confirm the locked message and mark the letters step **not tested**, not passed.
12. If the day is 10–16, inspect the Ramadhan/Lebaran hall event and its stage dressing. If not, mark those checks **not tested**, not passed.

### Session C — Device, input and accessibility (30–45 minutes)

- Physical Android phone: cold start to playable home, touch joystick, action button, body-swipe scrolling of long Settings/Buku Warung/phone lists, scrollbar dragging and back navigation. Record model, OS, RAM and observed issues.
- Physical controller: connect, map movement/action/back/emote, navigate a board with D-pad, confirm focus is visible.
- Keyboard-only desktop: complete onboarding, reach all nine areas by keyboard, open/close modals and use board actions.
- ID/EN: switch language mid-session; check labels in HUD, modals, phone, practice and the warung ledger.
- Reduce Camera Motion and Photo Mode: check comfort and exit paths.
- Round 52 adds screen-reader names/live regions and **Bacakan UI / Read UI Aloud** (system-voice narration of modal titles, dialogue, toasts and the focused control, opt-in in Settings). Turn on TalkBack (Android), VoiceOver (iOS) or a desktop screen reader and record what is actually announced: modal titles, dialogue, toasts, the focused control, the close-button name, dialogue control and HUD energy/mood bars. Then enable **Read UI Aloud** and listen with speakers and headphones; check volume, pronunciation, latency, the duplicate guard and turning narration off. Do not mark screen-reader support passed from code inspection alone.

### Session D — Human audio listening (20–30 minutes, desktop/iOS and current Android build)

Use laptop speakers and headphones. The 29 December Android debug build now uses the imported OGG path and may be included in listening checks; record the device and exact build hash. A physical Android listening pass is still required for Gate 15.

- Music themes across title, home, street, shift and night; are crossfades and volumes comfortable?
- Adaptive layers: motion/sparkle changes remain subtle but present.
- Ambience beds, footsteps, UI clicks, coin, door, chore, foley, phone and character voice barks: are they distinct, not harsh, and not repetitive over 20 minutes?
- Check menu music/SFX toggles and persistence.
- Record any clipping, abrupt cut, missing expected cue, excessive repetition or fatigue.

### Session E — Blind visual review (30–45 minutes)

The reviewer sees the 51 captures without developer labels in a shuffled order, or plays a session and then reviews stills. Check:

- ART identity: homekeeper fantasy and Indonesian domestic setting, not a shop-management game or another game's UI.
- Visual hierarchy and text readability at 1280×720, plus the 390×844/844×390/1024×768 QA fallbacks where available.
- Character staging, cropping, occluded UI, floating labels, exposed diorama edges, repeated assets and art consistency.
- Did the reviewer identify Warung Bu Tini as an ART errand stop? Did any area read as a clone of Warung Life Simulator 2.0?
- Did the new shop stage make the area feel unique rather than a reuse of Balai Warga? Be specific.

## 5. Task checklist

Use `PASS`, `PARTIAL`, `FAIL` or `NOT TESTED`; never leave a blank. Record evidence (timestamp/screenshot/note).

| ID | Task | Pass signal | Result/evidence |
|---|---|---|---|
| F1 | Cold launch and title | Playable within a reasonable time; no crash/black screen | |
| F2 | Onboarding and character creation | Name/style/skin visible and usable; can reach home | |
| F3 | Start shift and finish two chores | Controls understandable; completion feedback clear | |
| F4 | Movement and camera | Responsive; no jarring clipping or motion discomfort | |
| F4b | Project-authored character motion | Idle, Walk, Talk, Jump and Turn_L read naturally at gameplay speed; stride, arm swing and timing are not distractingly robotic, and there is no limb/skirt clipping or abrupt popping | |
| F5 | Phone and task read | Required next step understood without help | |
| F6 | Neighborhood map | Nine areas visible; route to Pasar Pagi, Balai Warga, Taman Bibit, Warung Bu Tini, Kantor Agensi ART and Posyandu Melati works | |
| W1 | Street portal to Warung Bu Tini | Arrives at shop; return portal works | |
| W2 | ART identity check | Shop reads as ART's customer-side household errand, not shop management | |
| W3 | Buy one shelf good | Exact cash deduction plus energy/mood feedback | |
| W4 | Take rice-pack kasbon | Clear cost; no cash credited; debt appears; daily limit explained | |
| W5 | Pay debt at counter | Balance, paid row and XP feedback make sense | |
| W6 | Settings audio | Android exposes normal SFX/BGM toggles; both change state and persist without a crash | |
| P1 | Pasar Pagi purchase | Price, daily special and stock understandable; purchase completes | |
| H1 | Hall notice/fund | Notice readable; fund/cap states understandable | |
| H2 | Seasonal event (if day 10–16) | Event rules, cost/reward and claimed state clear | |
| Y1 | Posyandu Melati growth record | Three child cards show both months' weights; Naik/Tetap/Turun choices and Save are clear; feedback, +XP/+mood, records count and same-day lock make sense; copy reads as illustrative community content, not medical advice | |
| G1 | Garden plant/water | Cost/benefit and daily watering rules understood | |
| A1 | Touch controls | Joystick/action/back usable on physical Android | |
| A2 | Controller | Movement/action/back/emote work; focus visible | |
| A3 | Language switch | Both locales remain readable and correct | |
| A4 | Reduce Motion | Option visible and changes camera behavior; when the OS reduce-motion preference is on, the control reads **On (System)** and is locked while the OS requests it | |
| A5 | List scrolling | Body drags scroll long Settings, Buku Warung and phone lists; short taps still activate; scrollbars still work | |
| A6 | Text & UI Size | 100/115/130% cycle is discoverable; text and controls enlarge without clipping or missing content; choice persists after restart | |
| A7 | Screen reader | With TalkBack/VoiceOver/desktop screen reader on, modal titles, dialogue, toasts and focused controls are announced; the modal close button, dialogue control and HUD energy/mood bars have useful localized names; live regions do not read excessively | |
| A8 | Read UI Aloud | The narrator control is discoverable and shows unavailable when no system voice exists; when on, modal titles, dialogue, toasts and focused controls are spoken by the system voice; it persists after restart, does not double-speak, and stops when turned off; judge pronunciation/volume/latency with human ears | |
| AU1 | Speaker listening | No harshness/clipping; music/ambience/foley balanced | |
| AU2 | Headphone listening | No fatigue, left/right issues or abrupt cuts | |
| V1 | Blind visual review | Identity, staging, readability and no clone confusion assessed | |

## 6. Severity and exit criteria

- **S1 Blocker:** crash, data loss, unusable core action, unreadable critical text, input dead-end.
- **S2 Major:** major confusion, severe clipping/overlap, missing required feedback, controller/touch task impossible.
- **S3 Minor:** friction, wording, minor visual overlap, inconsistent feedback with an obvious workaround.
- **S4 Polish:** small visual/copy/comfort improvements.

**Gate 15 may move to PASS only when all of the following are true:**

1. Recorded human sessions cover onboarding, a full shift, all nine areas, the warung errand, the career-office consultation, the Posyandu growth record, the letters reply if available, touch including body-swipe list scrolling, physical controller, audio listening (desktop/iOS and Android), reduce-motion/language checks, screen-reader and narrator validation and a blind visual review.
2. Physical low/mid-range Android device evidence exists; an emulator alone is not enough.
3. No unresolved S1 blocker remains and every S2 has either been fixed or explicitly accepted with a reason.
4. The evidence names the build, device(s), participant counts, dates and result for each task.
5. The goal owner reviews the collected results; the scorecard and release docs are refreshed from actual data.

Preparation, automation, this kit and expected outcomes cannot be counted as validation.

## 7. Recording template

Use [HUMAN_VALIDATION_RESULTS_TEMPLATE.md](HUMAN_VALIDATION_RESULTS_TEMPLATE.md) for each session. Store completed forms under `docs/release/validation/` with consent-appropriate names (for example `2026-12-30-session-01.md`). Do not commit personal contact details.

## 8. Related evidence

- [README](../../README.md) — current features, screenshots and counts.
- [Release readiness](RELEASE_READINESS.md) — Gate 13/15 and release checklist.
- [Android build evidence](ANDROID_BUILD_EVIDENCE.md) and [touch-scroll evidence](android-touch-scroll-evidence-2026-12-29.md) — current test artifact and what was verified on the emulator.
- [Web build evidence](WEB_BUILD_EVIDENCE.md) — refreshed tracked Web export and local live-web QA.
- [Refreshed parity report](../audits/2026-12-28-flagship-parity-refresh/REPORT.md) — scorecard and remaining gaps.
- [Product boundaries](../PRODUCT_BOUNDARIES.md) — ART identity and benchmark-only boundary.
- [Work handoff](../WORK_HANDOFF.md) — commands and current state.
