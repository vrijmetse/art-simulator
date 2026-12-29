# Web build evidence — 29 December 2026

**Status:** current tracked Web/PWA export in `web-dist/`, tested locally in a real browser. **Not deployed to production, not production-hardened and not human/visual reviewed.**

**Build:** 2026-12-29, Godot 4.7.2.stable.official.ed1daf0bf, Web preset, release export. The bundle includes the current content through Round 46 (**Text & UI Size** 100/115/130%, the Kantor Agensi ART office, the 22-app phone grid with **Surat Kampung** and its twelve family letters, Warung Bu Tini and the touch-scroll fix). **Round 50** added **Posyandu Melati**, the ninth walkable area and its growth board; **Round 52** adds the accessibility/narration slice (screen-reader live regions and names, opt-in **Read UI Aloud** system-voice narration, OS reduce-motion support). The project-authored Idle/Jump/Talk/Turn_L/Walk motion and packaged notices remain.

![ART Simulator Web title screen at 1280×720](images/web-title-1.6.0.jpg)

## Artifact

| Field | Value |
|---|---|
| Tracked directory | `web-dist/` |
| `index.pck` | 74,913,668 bytes; SHA-256 `c0612a4eb745b94677d24803abb1e8432a0bf7e7d7f1d12fff48f30227e6f714` |
| `index.pck` gzip wire size | 54,531,687 bytes gzip; QA 4G ETA 36.35 s at 12 Mbps |
| PCK contents | 906 files; includes Posyandu Melati, the accessibility/narration helper, and `assets/fonts/Fraunces-OFL.txt` and `licenses/DejaVu-LICENSE.txt`; S3TC standard atlases (22.92 MB) and BPTC lightmaps (10.00 MB); no mobile ETC2/ASTC set and no Android OGG bank |
| `index.wasm` | 39,514,754 bytes; SHA-256 `fc74679e3b97f76878947fcd4fbe1268cbfa6188182a2e33bbc3f5dc9bfa57d0` |
| `index.js` | 279,815 bytes; SHA-256 `33c94cb3175f3333b82e2a3be5e8e86f77986f0aa2042b1631f6367a4e5bb6ba` |
| `index.html` | 5,580 bytes; SHA-256 `293f6d02ef236e7332df6d2d41eba1db1f7378899d6408b869bcfb75c74eee27` |
| Service worker | 5,989 bytes; SHA-256 `bc778c0ab3117c08bd616a0481aea3764be5ca15c2de4636ffe9b058000be885`; `skipWaiting` and `clients.claim` present |
| Web preset | `vram_texture_compression/for_desktop=true`, `for_mobile=false`; `assets/audio/bank/*` excluded |

### Why the Web VRAM format set changed

An initial refresh with both desktop and mobile VRAM sets produced a 111,330,036-byte raw PCK and failed the project's **95 MB Web PCK budget** in `suite_2_assets`. The 95 MB guard was kept unchanged. The Web build now carries the desktop S3TC/BPTC texture set, matching the usual desktop-browser target, and excludes the 138-file Android-only OGG bank (Web uses the generated audio path). Native Android and iOS builds remain the mobile targets. The current raw PCK is 74,913,668 bytes.

## Reproduction

```bash
GODOT_BIN=/path/to/Godot bash scripts/export_web.sh

# production-like compressed local delivery
python3 scripts/serve_web.py --port 8787 &

# live-web suite (or run the whole gate with the same --url)
ART_CHROMIUM_BIN=/path/to/chrome-or-chromium \
  python3 scripts/qa_live_web.py \
  --url http://127.0.0.1:8787 \
  --json-out /tmp/art-web.json

python3 scripts/qa_gate.py \
  --godot-bin /path/to/Godot \
  --url http://127.0.0.1:8787 \
  --skip-vision --perf-strict \
  --report /tmp/art-quality-audit/r52-web-gate.json
```

`scripts/serve_web.py` gzips the PCK/WASM/JS/HTML so the test exercises a production-like wire payload; the plain Python file server does not. `ART_CHROMIUM_BIN` selects a browser when `chromium` is not on PATH. If the QA process uses an isolated `HOME` on macOS, set `HERMES_REAL_HOME` to the real user home: Chrome needs it for Crashpad/network services, while the ephemeral Chrome profile stays in the temp directory.

The live-web harness was also hardened for current Chrome: it ignores blank `about:blank` targets, allows software WebGL with `--enable-unsafe-swiftshader`, and gives Chrome its real HOME without leaving a profile in that HOME.

## Browser validation

- **Final Web-enabled gate:** `/tmp/art-quality-audit/r52-web-gate.json` — **12/12 suites passed** on the rebuilt Round 52 bundle. It adds `suite_7_live_web` to the 11 offline suites: **2,890 Godot assertions**, 48 Vitest, **23 Python**, 25 live-ops client checks, `suite_2_assets` Web PCK budget pass, and the standard UI/contrast/LQA/audio/economy/fuzz/E2E checks. UI: **1,151 controls** at four standard viewports plus **576 controls** in two 130% large-text passes, 0 layout violations; contrast **1,013**, worst 4.54. Performance in this run: **5.6 ms average / 10.7 ms p95** across ten stages, 600 draw calls, **174,968** primitives, **149.4 MB** texture VRAM (desktop reference measurement).
- **Live web suite result:** HTTP 200; gzip `index.pck` wire **54,531,687 bytes**; service worker 200 with `skipWaiting` and `clients.claim`; WebGL canvas `1280×463` in the headless window; cold load **18.51 s** under headless SwiftShader; mobile-emulation canvas CSS `390×844`; **zero** console/runtime errors and **zero** HTTP ≥400 asset errors.
- **Interactive browser smoke (Playwright Chromium 1255 / Chrome for Testing, headless, 1280×720):** on the Round 46 bundle (same interaction code through Round 52), opened **Settings**, wheel-scrolled to **Text & UI Size**, cycled 100% → 115% → 130%, reloaded the page and confirmed the title persisted at 130%; console errors were **zero**. Round 52 verifies the rebuilt PCK with the accessibility/narration slice, Posyandu Melati, project-authored character motion and both notices inside the Web-enabled gate; it did not exercise screen-reader exposure or browser TTS, and the Settings narrator control was not interacted with in a real browser. The Round 44 bundle smoke reached **Mulai Baru → character creation → Mulai Kerja → home → phone grid → Surat Kampung locked state**; the earlier Round 43 bundle covered map → Kantor Agensi ART.
- Screenshots: [Web title](images/web-title-1.6.0.jpg), [Web character creation](images/web-onboarding-1.6.0.jpg), [Web home](images/web-home-1.6.0.jpg), [Web eight-destination map](images/web-map-1.6.0.jpg), [Web office](images/web-office-1.6.0.jpg), [Web phone grid with Surat Kampung](images/web-phone-letters-1.6.0.jpg), [Web letters locked state](images/web-letters-locked-1.6.0.jpg), [Web Settings at 130%](images/web-settings-large-text-1.6.0.jpg), [Web title after reload at 130%](images/web-title-large-text-1.6.0.jpg).

## Limits

- Not deployed to a public URL; production CDN, TLS, cache headers, compression negotiation and the service worker's offline/update behavior have not been tested in production. The local server serves gzip with `Cache-Control: no-cache`.
- The live-web suite checks the canvas/PWA/asset errors, not gameplay, input feel, text readability or visual quality.
- The visual-AI/vision suite and human playtest/review were not run. Gate 15 remains FAIL.
- The Web bundle uses desktop S3TC/BPTC VRAM formats. Mobile-browser GPU texture compatibility was not validated; native Android/iOS builds are the primary mobile targets.
- Web audio still uses the generated-PCM path, not the Android imported OGG bank; heard audio quality was not reviewed.
- Browser screen-reader exposure of the new accessibility metadata and browser/OS TTS availability were not validated, and no human listened to the narrator. Screen-reader semantics and live regions remain unverified by assistive technology on every platform.
- The headless cold-load time is a software-rendered local measurement, not a production network or hardware performance claim.

[Android build evidence](ANDROID_BUILD_EVIDENCE.md) · [Touch-scroll evidence](android-touch-scroll-evidence-2026-12-29.md) · [Human validation kit](HUMAN_VALIDATION_KIT.md) · [Work handoff](../WORK_HANDOFF.md)
