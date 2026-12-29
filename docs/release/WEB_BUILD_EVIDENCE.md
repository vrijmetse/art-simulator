# Web build evidence — 29 December 2026

**Status:** current tracked Web/PWA export in `web-dist/`, tested locally in a real browser. **Not deployed to production, not production-hardened and not human/visual reviewed.**

**Build:** 2026-12-29, Godot 4.7.2.stable.official.ed1daf0bf, Web preset, release export. The bundle includes the current content through Round 46: **Text & UI Size** (100/115/130%), eight walkable areas, the Kantor Agensi ART career office, the 22-app phone grid with **Surat Kampung** and its twelve family letters, Warung Bu Tini, the touch-scroll fix and the refreshed UI/QA work.

![ART Simulator Web title screen at 1280×720](images/web-title-1.6.0.jpg)

## Artifact

| Field | Value |
|---|---|
| Tracked directory | `web-dist/` |
| `index.pck` | 75,042,456 bytes; SHA-256 `11d353701dfe9a86ba0c849f947403026948962f61bd24567e61eecf7e9b2288` |
| `index.pck` gzip wire size | 54,672,162 bytes gzip; QA 4G ETA 36.45 s at 12 Mbps |
| PCK contents | 896 files; S3TC standard atlases (22.92 MB) and BPTC lightmaps (10.00 MB); no mobile ETC2/ASTC set and no Android OGG bank |
| `index.wasm` | 39,514,754 bytes; SHA-256 `fc74679e3b97f76878947fcd4fbe1268cbfa6188182a2e33bbc3f5dc9bfa57d0` |
| `index.js` | 279,815 bytes; SHA-256 `33c94cb3175f3333b82e2a3be5e8e86f77986f0aa2042b1631f6367a4e5bb6ba` |
| `index.html` | 5,580 bytes; SHA-256 `514edb72801dbdaff6084a9859c5b60add528987c85b240901d50dc18c44846a` |
| Service worker | 5,989 bytes; SHA-256 `11b52a475a99a2ad0f627b675d6244a00ddd27f847ca5f631be823a0ab2c92e7`; `skipWaiting` and `clients.claim` present |
| Web preset | `vram_texture_compression/for_desktop=true`, `for_mobile=false`; `assets/audio/bank/*` excluded |

### Why the Web VRAM format set changed

An initial refresh with both desktop and mobile VRAM sets produced a 111,330,036-byte raw PCK and failed the project's **95 MB Web PCK budget** in `suite_2_assets`. The 95 MB guard was kept unchanged. The Web build now carries the desktop S3TC/BPTC texture set, matching the usual desktop-browser target, and excludes the 138-file Android-only OGG bank (Web uses the generated audio path). Native Android and iOS builds remain the mobile targets. The current raw PCK is 75,042,456 bytes.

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
  --report /tmp/art-quality-audit/r47-web-gate.json
```

`scripts/serve_web.py` gzips the PCK/WASM/JS/HTML so the test exercises a production-like wire payload; the plain Python file server does not. `ART_CHROMIUM_BIN` selects a browser when `chromium` is not on PATH. If the QA process uses an isolated `HOME` on macOS, set `HERMES_REAL_HOME` to the real user home: Chrome needs it for Crashpad/network services, while the ephemeral Chrome profile stays in the temp directory.

The live-web harness was also hardened for current Chrome: it ignores blank `about:blank` targets, allows software WebGL with `--enable-unsafe-swiftshader`, and gives Chrome its real HOME without leaving a profile in that HOME.

## Browser validation

- **Final Web-enabled gate:** `/tmp/art-quality-audit/r47-web-gate.json` — **12/12 suites passed** on the unchanged Round 46 bundle (Round 47 re-check after adding the provenance ledger and tests). It adds `suite_7_live_web` to the 11 offline suites: **2,817 Godot assertions**, 48 Vitest, **23 Python**, 25 live-ops client checks, `suite_2_assets` Web PCK budget pass, and the standard UI/contrast/LQA/audio/economy/fuzz/E2E checks. UI: **1,123 controls** at four standard viewports plus **562 controls** in two 130% large-text passes, 0 layout violations; contrast **995**, worst 4.54. Performance in this run: **5.2 ms average / 9.5 ms p95**, 599 draw calls, **185,481** primitives, **148.8 MB** texture VRAM (desktop reference measurement).
- **Live web suite result:** HTTP 200; gzip `index.pck` wire **54,672,162 bytes**; service worker 200 with `skipWaiting` and `clients.claim`; WebGL canvas `1280×463` in the headless window; cold load **20.48 s** under headless SwiftShader; mobile-emulation canvas CSS `390×844`; **zero** console/runtime errors and **zero** HTTP ≥400 asset errors.
- **Interactive browser smoke (Playwright Chromium 1255 / Chrome for Testing, headless, 1280×720):** on the current bundle, opened **Settings**, wheel-scrolled to **Text & UI Size**, cycled 100% → 115% → 130%, reloaded the page and confirmed the title persisted at 130%; console errors were **zero**. The Round 44 bundle smoke reached **Mulai Baru → character creation → Mulai Kerja → home → phone grid → Surat Kampung locked state**; the earlier Round 43 bundle covered map → Kantor Agensi ART.
- Screenshots: [Web title](images/web-title-1.6.0.jpg), [Web character creation](images/web-onboarding-1.6.0.jpg), [Web home](images/web-home-1.6.0.jpg), [Web eight-destination map](images/web-map-1.6.0.jpg), [Web office](images/web-office-1.6.0.jpg), [Web phone grid with Surat Kampung](images/web-phone-letters-1.6.0.jpg), [Web letters locked state](images/web-letters-locked-1.6.0.jpg), [Web Settings at 130%](images/web-settings-large-text-1.6.0.jpg), [Web title after reload at 130%](images/web-title-large-text-1.6.0.jpg).

## Limits

- Not deployed to a public URL; production CDN, TLS, cache headers, compression negotiation and the service worker's offline/update behavior have not been tested in production. The local server serves gzip with `Cache-Control: no-cache`.
- The live-web suite checks the canvas/PWA/asset errors, not gameplay, input feel, text readability or visual quality.
- The visual-AI/vision suite and human playtest/review were not run. Gate 15 remains FAIL.
- The Web bundle uses desktop S3TC/BPTC VRAM formats. Mobile-browser GPU texture compatibility was not validated; native Android/iOS builds are the primary mobile targets.
- Web audio still uses the generated-PCM path, not the Android imported OGG bank; heard audio quality was not reviewed.
- The headless cold-load time is a software-rendered local measurement, not a production network or hardware performance claim.

[Android build evidence](ANDROID_BUILD_EVIDENCE.md) · [Touch-scroll evidence](android-touch-scroll-evidence-2026-12-29.md) · [Human validation kit](HUMAN_VALIDATION_KIT.md) · [Work handoff](../WORK_HANDOFF.md)
