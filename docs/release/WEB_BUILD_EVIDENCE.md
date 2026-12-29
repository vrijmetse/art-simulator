# Web build evidence — 29 December 2026

**Status:** current tracked Web/PWA export in `web-dist/`, tested locally in a real browser. **Not deployed to production, not production-hardened and not human/visual reviewed.**

**Build:** 2026-12-29, Godot 4.7.2.stable.official.ed1daf0bf, Web preset, release export. The bundle includes the current content through Round 46 (**Text & UI Size** 100/115/130%, the Kantor Agensi ART office, the 22-app phone grid with **Surat Kampung** and its twelve family letters, Warung Bu Tini and the touch-scroll fix). **Round 50** adds **Posyandu Melati**, the ninth walkable area and its growth board; the project-authored Idle/Jump/Talk/Turn_L/Walk motion and packaged notices remain.

![ART Simulator Web title screen at 1280×720](images/web-title-1.6.0.jpg)

## Artifact

| Field | Value |
|---|---|
| Tracked directory | `web-dist/` |
| `index.pck` | 74,905,896 bytes; SHA-256 `a84fb807b82a2e1360d2692baa14b90d0f26e97859282b858b3d2ea3144bd2d9` |
| `index.pck` gzip wire size | 54,523,059 bytes gzip; QA 4G ETA 36.35 s at 12 Mbps |
| PCK contents | 904 files; includes Posyandu Melati and `assets/fonts/Fraunces-OFL.txt` and `licenses/DejaVu-LICENSE.txt`; S3TC standard atlases (22.92 MB) and BPTC lightmaps (10.00 MB); no mobile ETC2/ASTC set and no Android OGG bank |
| `index.wasm` | 39,514,754 bytes; SHA-256 `fc74679e3b97f76878947fcd4fbe1268cbfa6188182a2e33bbc3f5dc9bfa57d0` |
| `index.js` | 279,815 bytes; SHA-256 `33c94cb3175f3333b82e2a3be5e8e86f77986f0aa2042b1631f6367a4e5bb6ba` |
| `index.html` | 5,580 bytes; SHA-256 `9e289e0c3ba24f55502d253a6a47fa06d468412819dfb50a76f5931de88e5408` |
| Service worker | 5,989 bytes; SHA-256 `0d2c7f87f95182fe65172b36420f4bcc08f1378fb2f3066f361f0dd54487ade2`; `skipWaiting` and `clients.claim` present |
| Web preset | `vram_texture_compression/for_desktop=true`, `for_mobile=false`; `assets/audio/bank/*` excluded |

### Why the Web VRAM format set changed

An initial refresh with both desktop and mobile VRAM sets produced a 111,330,036-byte raw PCK and failed the project's **95 MB Web PCK budget** in `suite_2_assets`. The 95 MB guard was kept unchanged. The Web build now carries the desktop S3TC/BPTC texture set, matching the usual desktop-browser target, and excludes the 138-file Android-only OGG bank (Web uses the generated audio path). Native Android and iOS builds remain the mobile targets. The current raw PCK is 74,905,896 bytes.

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
  --report /tmp/art-quality-audit/r50-web-gate.json
```

`scripts/serve_web.py` gzips the PCK/WASM/JS/HTML so the test exercises a production-like wire payload; the plain Python file server does not. `ART_CHROMIUM_BIN` selects a browser when `chromium` is not on PATH. If the QA process uses an isolated `HOME` on macOS, set `HERMES_REAL_HOME` to the real user home: Chrome needs it for Crashpad/network services, while the ephemeral Chrome profile stays in the temp directory.

The live-web harness was also hardened for current Chrome: it ignores blank `about:blank` targets, allows software WebGL with `--enable-unsafe-swiftshader`, and gives Chrome its real HOME without leaving a profile in that HOME.

## Browser validation

- **Final Web-enabled gate:** `/tmp/art-quality-audit/r50-web-gate.json` — **12/12 suites passed** on the rebuilt Round 50 bundle. It adds `suite_7_live_web` to the 11 offline suites: **2,860 Godot assertions**, 48 Vitest, **23 Python**, 25 live-ops client checks, `suite_2_assets` Web PCK budget pass, and the standard UI/contrast/LQA/audio/economy/fuzz/E2E checks. UI: **1,147 controls** at four standard viewports plus **574 controls** in two 130% large-text passes, 0 layout violations; contrast **1,012**, worst 4.54. Performance in this run: **6.7 ms average / 9.3 ms p95** across ten stages, 600 draw calls, **174,728** primitives, **149.4 MB** texture VRAM (desktop reference measurement).
- **Live web suite result:** HTTP 200; gzip `index.pck` wire **54,523,059 bytes**; service worker 200 with `skipWaiting` and `clients.claim`; WebGL canvas `1280×463` in the headless window; cold load **17.58 s** under headless SwiftShader; mobile-emulation canvas CSS `390×844`; **zero** console/runtime errors and **zero** HTTP ≥400 asset errors.
- **Interactive browser smoke (Playwright Chromium 1255 / Chrome for Testing, headless, 1280×720):** on the Round 46 bundle (same interaction code as Round 50), opened **Settings**, wheel-scrolled to **Text & UI Size**, cycled 100% → 115% → 130%, reloaded the page and confirmed the title persisted at 130%; console errors were **zero**. Round 50 verifies the rebuilt PCK with Posyandu Melati, project-authored character motion and both notices inside the Web-enabled gate. The Round 44 bundle smoke reached **Mulai Baru → character creation → Mulai Kerja → home → phone grid → Surat Kampung locked state**; the earlier Round 43 bundle covered map → Kantor Agensi ART.
- Screenshots: [Web title](images/web-title-1.6.0.jpg), [Web character creation](images/web-onboarding-1.6.0.jpg), [Web home](images/web-home-1.6.0.jpg), [Web eight-destination map](images/web-map-1.6.0.jpg), [Web office](images/web-office-1.6.0.jpg), [Web phone grid with Surat Kampung](images/web-phone-letters-1.6.0.jpg), [Web letters locked state](images/web-letters-locked-1.6.0.jpg), [Web Settings at 130%](images/web-settings-large-text-1.6.0.jpg), [Web title after reload at 130%](images/web-title-large-text-1.6.0.jpg).

## Limits

- Not deployed to a public URL; production CDN, TLS, cache headers, compression negotiation and the service worker's offline/update behavior have not been tested in production. The local server serves gzip with `Cache-Control: no-cache`.
- The live-web suite checks the canvas/PWA/asset errors, not gameplay, input feel, text readability or visual quality.
- The visual-AI/vision suite and human playtest/review were not run. Gate 15 remains FAIL.
- The Web bundle uses desktop S3TC/BPTC VRAM formats. Mobile-browser GPU texture compatibility was not validated; native Android/iOS builds are the primary mobile targets.
- Web audio still uses the generated-PCM path, not the Android imported OGG bank; heard audio quality was not reviewed.
- The headless cold-load time is a software-rendered local measurement, not a production network or hardware performance claim.

[Android build evidence](ANDROID_BUILD_EVIDENCE.md) · [Touch-scroll evidence](android-touch-scroll-evidence-2026-12-29.md) · [Human validation kit](HUMAN_VALIDATION_KIT.md) · [Work handoff](../WORK_HANDOFF.md)
