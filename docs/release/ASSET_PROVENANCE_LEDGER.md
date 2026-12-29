# ART Simulator release asset provenance ledger

**Generated file — edit `scripts/asset_provenance.py` and regenerate; do not hand-edit.**

Source review date: 2026-12-29. This ledger covers every non-generated source file under `godot/assets/` that is shipped in the Godot release. The full per-file inventory, including SHA-256 hashes, is in [`ASSET_PROVENANCE_LEDGER.json`](ASSET_PROVENANCE_LEDGER.json).

## Status

- **Release-ready: NO**
- Inventoried files: **823** (822 asset entries and 1 licence text)
- Cleared entries: **808**
- Unresolved entries: **15**
- Open provenance blockers: **2**

This is a complete inventory, not a legal clearance. The unresolved motion rights are a real release blocker and must not be treated as licensed.

## Scope

- Included: godot/assets/** source files; excludes .import and .uid metadata and the gitignored raw/ authoring directory.
- Excluded:
  - godot/assets/**/*.import (Godot-generated import metadata)
  - godot/assets/raw/** (gitignored authoring inputs, not shipped)
  - public/** (legacy TypeScript prototype, not part of the Godot release build)
  - docs/** (documentation and evidence images, not shipped game assets; licence notices listed below are the exception)
  - .rea-warung-life/** (local competitor benchmark extraction, not distributed)
  - web-dist/** and build/** (generated build outputs)

## Source families

| ID | Source | License | Files | Evidence / notes |
|---|---|---|---:|---|
| `project` | ART Simulator project-original work | Project original | 785 | [https://github.com/vrijmetse/art-simulator](https://github.com/vrijmetse/art-simulator) |
| `makehuman` | MakeHuman / MPFB2 base character meshes and bundled assets (via MMWilliams/char-kit) | CC0-1.0 | 163 | [https://github.com/MMWilliams/char-kit](https://github.com/MMWilliams/char-kit) · [https://static.makehumancommunity.org/about/license.html](https://static.makehumancommunity.org/about/license.html) |
| `charkit_motion` | MMWilliams char-kit / npcforge motion-capture clips | UNRESOLVED | 15 | [https://github.com/MMWilliams/char-kit](https://github.com/MMWilliams/char-kit) |
| `kenney` | Kenney CC0 asset packs (Furniture Kit, City Kit Suburban, Car Kit) | CC0-1.0 | 18 | [https://kenney.nl/assets/furniture-kit](https://kenney.nl/assets/furniture-kit) · [https://kenney.nl/assets/city-kit-suburban](https://kenney.nl/assets/city-kit-suburban) · [https://kenney.nl/assets/car-kit](https://kenney.nl/assets/car-kit) |
| `quaternius_nature` | Quaternius Stylized Nature MegaKit | CC0-1.0 | 41 | [https://quaternius.com/packs/stylizednaturemegakit.html](https://quaternius.com/packs/stylizednaturemegakit.html) |
| `polyhaven` | Poly Haven PBR texture library | CC0-1.0 | 129 | [https://polyhaven.com/license](https://polyhaven.com/license) |
| `fraunces` | Fraunces display font | SIL OFL 1.1 | 4 | [https://github.com/undercasetype/Fraunces](https://github.com/undercasetype/Fraunces) · notice: `godot/assets/fonts/Fraunces-OFL.txt` |
| `dejavu` | DejaVu Sans font | Bitstream Vera + Arev font licences (DejaVu changes public domain) | 1 | [https://github.com/dejavu-fonts/dejavu-fonts](https://github.com/dejavu-fonts/dejavu-fonts) · notice: `docs/release/licenses/DejaVu-LICENSE.txt` |

## File categories

| Category | Files |
|---|---:|
| Character GLBs (geometry CC0; motion unresolved) (`character_model`) | 15 |
| Character textures and project-painted garments (`character_texture`) | 108 |
| Environment/stage GLBs (project + CC0 composites) (`environment_composite`) | 10 |
| Fonts (`font`) | 3 |
| Font licence text (`license_text`) | 1 |
| Character portraits (project renders) (`project_character_portrait`) | 40 |
| Project-generated audio (offline bank) (`project_generated_audio`) | 139 |
| Project app icon (`project_generated_icon`) | 1 |
| Project-generated lightmaps (`project_generated_lightmap`) | 10 |
| Project-generated textures (`project_generated_texture`) | 298 |
| Project-generated UI and icon art (`project_generated_ui`) | 34 |
| Project-generated vehicles (`project_generated_vehicle`) | 2 |
| Third-party texture derivatives (CC0) (`third_party_texture_derived`) | 138 |
| Poly Haven raw PBR sources (`third_party_texture_source`) | 24 |

## Unresolved rights

The following character GLBs include imported third-party motion clips. The upstream character kit's README warns that the motion is third-party motion capture and that redistribution rights must be checked. These files are **not** licensed by the MakeHuman CC0 grant that covers the base meshes.

| Character GLB | Unresolved embedded clips |
|---|---|
| `godot/assets/models/char_agus.glb` | Idle, Jump, Talk, Turn_L, Walk |
| `godot/assets/models/char_art.glb` | Idle, Jump, Talk, Turn_L, Walk |
| `godot/assets/models/char_art_elite.glb` | Idle, Jump, Talk, Turn_L, Walk |
| `godot/assets/models/char_art_hijab.glb` | Idle, Jump, Talk, Turn_L, Walk |
| `godot/assets/models/char_art_pro.glb` | Idle, Jump, Talk, Turn_L, Walk |
| `godot/assets/models/char_budi.glb` | Idle, Jump, Talk, Turn_L, Walk |
| `godot/assets/models/char_dewi.glb` | Idle, Jump, Talk, Turn_L, Walk |
| `godot/assets/models/char_hendra.glb` | Idle, Jump, Talk, Turn_L, Walk |
| `godot/assets/models/char_ibu.glb` | Idle, Jump, Talk, Turn_L, Walk |
| `godot/assets/models/char_kakak.glb` | Idle, Jump, Talk, Turn_L, Walk |
| `godot/assets/models/char_kurir.glb` | Idle, Jump, Talk, Turn_L, Walk |
| `godot/assets/models/char_ojek.glb` | Idle, Jump, Talk, Turn_L, Walk |
| `godot/assets/models/char_pak_rt.glb` | Idle, Jump, Talk, Turn_L, Walk |
| `godot/assets/models/char_pelajar.glb` | Idle, Jump, Talk, Turn_L, Walk |
| `godot/assets/models/char_rina.glb` | Idle, Jump, Talk, Turn_L, Walk |

## Open release blockers

### `character-motion-licence` — **open**

The third-party motion-capture rights for character clips Idle, Jump, Talk, Turn_L and Walk are not documented by the upstream char-kit/npcforge project.

**Needed:** Obtain written licence evidence from the upstream motion source, or replace the five imported clips with project-authored motion. Clean and Celebrate are already project-authored.

**Affected:**
- `godot/assets/models/char_agus.glb`
- `godot/assets/models/char_art.glb`
- `godot/assets/models/char_art_elite.glb`
- `godot/assets/models/char_art_hijab.glb`
- `godot/assets/models/char_art_pro.glb`
- `godot/assets/models/char_budi.glb`
- `godot/assets/models/char_dewi.glb`
- `godot/assets/models/char_hendra.glb`
- `godot/assets/models/char_ibu.glb`
- `godot/assets/models/char_kakak.glb`
- `godot/assets/models/char_kurir.glb`
- `godot/assets/models/char_ojek.glb`
- `godot/assets/models/char_pak_rt.glb`
- `godot/assets/models/char_pelajar.glb`
- `godot/assets/models/char_rina.glb`

### `package-third-party-notices` — **open**

The Fraunces OFL and DejaVu font licence texts exist in the repository but are not currently included in the packed PCK/APK/IPA builds.

**Needed:** Ship both licence notices with every store/Web/mobile distribution; make the packaging step part of the release build.

**Affected:**
- `godot/assets/fonts/Fraunces-OFL.txt`
- `docs/release/licenses/DejaVu-LICENSE.txt`

## Notices

| Source | Notice file | SHA-256 | Packaging |
|---|---|---|---|
| `fraunces` | `godot/assets/fonts/Fraunces-OFL.txt` | `bdf4c22802eaf804f998195871c6b8938aac2ac14b2d78a8bd66a6f1eced833b` | not included in the current PCK/APK/IPA; include in the release distribution |
| `dejavu` | `docs/release/licenses/DejaVu-LICENSE.txt` | `7a083b136e64d064794c3419751e5c7dd10d2f64c108fe5ba161eae5e5958a93` | not included in the current PCK/APK/IPA; include in the release distribution |

CC0 sources do not require attribution, but their source identity is recorded above. The two font notices must accompany the font files in the distributed app and store materials.

## Source notes

- **`project`:** Assets authored or generated by this project: code-driven textures, lightmaps, UI art, portraits, audio, vehicles, writing and gameplay design.
- **`makehuman`:** The char-kit README states that the characters are MakeHuman/MPFB2 output and that MakeHuman's meshes and bundled assets are CC0. The project applies its own Indonesian wardrobe, hair, face and skin edits.
- **`charkit_motion`:** The upstream char-kit README says: "The motion is third-party motion capture retargeted onto this rig. Check the licence of your own animation sources before redistributing a build of this kit." The linked npcforge source is not public and no motion licence evidence is present in this repository.
- **`kenney`:** Environment builders import furniture, props and vehicles from these packs, then merge, re-material and re-texture them into the final stages.
- **`quaternius_nature`:** Trees, bushes and flowers (for example common-tree-1/2 and bush-common-flowers) are imported into the garden and street stages.
- **`polyhaven`:** Raw maps live in textures/polyhaven; derived and tinted _ph_ maps are baked into stage materials.
- **`fraunces`:** Fraunces-Display and Fraunces-Semibold are static instances used for display headings and the project wordmark. The notice must accompany the distributed font.
- **`dejavu`:** DejaVuSans.ttf is the project UI face. Its notice must accompany the distributed font.
- **`unclassified`:** This file does not match a known source family. Classify it in scripts/asset_provenance.py before release.

## Regenerate / check

```bash
# Regenerate both ledger files after changing release assets
python3 scripts/asset_provenance.py --write

# Verify the committed ledger is current
python3 scripts/asset_provenance.py --check

# Release check (also fails while provenance blockers remain)
python3 scripts/asset_provenance.py --check --release
```
