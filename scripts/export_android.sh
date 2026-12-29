#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GODOT_BIN="${GODOT_BIN:-}"
if [ -z "$GODOT_BIN" ]; then
  GODOT_BIN="$(command -v godot4 || command -v godot || true)"
fi
if [ -z "$GODOT_BIN" ]; then
  echo "Godot 4.7.2 not found. Set GODOT_BIN or put godot4/godot on PATH." >&2
  exit 1
fi
OUT_APK="$ROOT/build/art-simulator-debug.apk"

mkdir -p "$ROOT/build"

# These settings are required for a working Android export: ETC2/ASTC texture
# compression and network access for the account/cloud client.
if ! grep -q '^textures/vram_compression/import_etc2_astc=true$' "$ROOT/godot/project.godot"; then
  echo "Android export needs textures/vram_compression/import_etc2_astc=true in godot/project.godot." >&2
  exit 1
fi
if ! grep -q '^permissions/internet=true$' "$ROOT/godot/export_presets.cfg"; then
  echo "Android export needs permissions/internet=true in godot/export_presets.cfg." >&2
  exit 1
fi

# Import mobile texture formats, then ensure tests pass before exporting APK.
"$GODOT_BIN" --headless --path "$ROOT/godot" --import
"$GODOT_BIN" --headless --path "$ROOT/godot" -s res://tests/run_tests.gd

"$GODOT_BIN" --headless --path "$ROOT/godot" --export-debug "Android" "$OUT_APK"

APKSIGNER="$(command -v apksigner || true)"
if [ -z "$APKSIGNER" ] && [ -n "${ANDROID_HOME:-}" ] && [ -d "$ANDROID_HOME/build-tools" ]; then
  LATEST_BUILD_TOOLS="$(ls -1 "$ANDROID_HOME/build-tools" | sort -V | tail -1)"
  APKSIGNER="$ANDROID_HOME/build-tools/$LATEST_BUILD_TOOLS/apksigner"
fi
if [ -n "$APKSIGNER" ] && [ -x "$APKSIGNER" ]; then
  "$APKSIGNER" verify --verbose "$OUT_APK"
else
  echo "apksigner not found; APK was exported but signature was not verified." >&2
fi

if command -v sha256sum >/dev/null 2>&1; then
  sha256sum "$OUT_APK" | tee "$OUT_APK.sha256"
elif command -v shasum >/dev/null 2>&1; then
  shasum -a 256 "$OUT_APK" | tee "$OUT_APK.sha256"
fi
ls -lh "$OUT_APK"
