#!/usr/bin/env bash
# Build a current iOS device archive for local development/testing.
#
# Requirements:
#   - macOS + Xcode with an Apple Development signing identity
#   - Godot 4.7.2 with the iOS export template installed
#   - IOS_TEAM_ID set to the Apple Personal/Development team id
#
# Usage:
#   IOS_TEAM_ID=TKRZU4477P bash scripts/export_ios.sh
#   IOS_OUTPUT_DIR=/path/to/build/ios IOS_ARCHIVE_NAME=ART-Simulator-r16.xcarchive \
#     IOS_TEAM_ID=... bash scripts/export_ios.sh
#
# If the current HOME has no Godot 4.7.2 iOS export template, point
# GODOT_HOME at a home directory that does. Godot's import/TDD/export then run
# with HOME=$GODOT_HOME; xcodebuild keeps the real HOME for signing/keychain
# access. GODOT_HOME is only needed when the template is not installed normally.
#   GODOT_HOME=/path/to/isolated-godot-home IOS_TEAM_ID=... bash scripts/export_ios.sh
#
# This intentionally builds a local development-signed archive, not a store
# package. The iOS preset keeps application/app_store_team_id empty in source;
# this script substitutes IOS_TEAM_ID only while Godot generates the Xcode
# project, then restores the tracked preset.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
GODOT="${GODOT_BIN:-$(command -v godot4 || command -v godot || true)}"
if [ -z "$GODOT" ]; then
  echo "Godot 4.7.2 not found. Set GODOT_BIN." >&2
  exit 1
fi
TEAM="${IOS_TEAM_ID:-}"
if [ -z "$TEAM" ]; then
  echo "Set IOS_TEAM_ID to the Apple Development team id (e.g. from security find-identity)." >&2
  exit 1
fi
OUT="${IOS_OUTPUT_DIR:-$ROOT/build/ios}"
ARCHIVE_NAME="${IOS_ARCHIVE_NAME:-ART-Simulator.xcarchive}"
mkdir -p "$OUT"
OUT="$(cd "$OUT" && pwd)"
GODOT_HOME="${GODOT_HOME:-}"
GODOT_TEMPLATE_VERSION="${GODOT_TEMPLATE_VERSION:-4.7.2.stable}"
TEMPLATE_HOME="${GODOT_HOME:-$HOME}"
TEMPLATE_DIR="$TEMPLATE_HOME/Library/Application Support/Godot/export_templates/$GODOT_TEMPLATE_VERSION"
if [ ! -f "$TEMPLATE_DIR/ios.zip" ]; then
  echo "No iOS template at: $TEMPLATE_DIR/ios.zip" >&2
  echo "Install the Godot $GODOT_TEMPLATE_VERSION export templates, or set GODOT_HOME" >&2
  echo "to a home directory that contains them. Xcode signing still uses HOME." >&2
  exit 1
fi
run_godot() {
  if [ -n "$GODOT_HOME" ]; then
    env HOME="$GODOT_HOME" "$GODOT" "$@"
  else
    "$GODOT" "$@"
  fi
}
PRESET="$ROOT/godot/export_presets.cfg"
BACKUP="$(mktemp /tmp/art-export-presets.XXXXXX)"
cp "$PRESET" "$BACKUP"
cleanup() {
  cp "$BACKUP" "$PRESET"
  rm -f "$BACKUP"
}
trap cleanup EXIT

echo "[iOS] Running Godot import and TDD..."
run_godot --headless --path "$ROOT/godot" --import
run_godot --headless --path "$ROOT/godot" -s res://tests/run_tests.gd

echo "[iOS] Temporarily supplying the signing team to the export preset..."
python3 - "$PRESET" "$TEAM" <<'PY'
import re, sys
from pathlib import Path
path, team = sys.argv[1], sys.argv[2]
text = Path(path).read_text()
pattern = re.compile(r'(\[preset\.2\.options\].*?application/app_store_team_id=")[^"]*(")', re.S)
updated, count = pattern.subn(lambda m: m.group(1) + team + m.group(2), text, count=1)
if count != 1:
    raise SystemExit("Could not locate the iOS export preset's app_store_team_id")
Path(path).write_text(updated)
PY

echo "[iOS] Exporting the generated Xcode project and current PCK..."
EXPORT_RC=0
run_godot --headless --path "$ROOT/godot" --export-release "iOS" "$OUT/ART-Simulator.ipa" \
  > "$OUT/godot-export.log" 2>&1 || EXPORT_RC=$?
# Godot's own archive step uses the real-home DerivedData and can fail under
# sandboxed/agent runs. The Xcode project is complete before that step and we
# build/sign it ourselves below with an explicit DerivedData path.
cp "$BACKUP" "$PRESET"
trap - EXIT
rm -f "$BACKUP"
if [ "$EXPORT_RC" -ne 0 ]; then
  echo "[iOS] Godot's built-in archive step returned $EXPORT_RC; using the generated Xcode project." >&2
fi

XCODEPROJ="$OUT/ART-Simulator.xcodeproj"
if [ ! -d "$XCODEPROJ" ]; then
  echo "[iOS] Xcode project was not generated: $XCODEPROJ" >&2
  exit 1
fi

# Godot 4.7.2's iOS template references SDL_IsIPad/SDL_IsAppleTV without
# defining them. This is the documented upstream fix from Godot PR #123903.
python3 - "$OUT/ART-Simulator/dummy.cpp" <<'PY'
import sys
from pathlib import Path
path = Path(sys.argv[1])
text = path.read_text()
if "SDL_IsIPad" not in text:
    shim = '''

// Godot 4.7.2 iOS template workaround: libgodot.a references these SDL
// functions without defining them. Official upstream fix from Godot PR #123903,
// applied only to this local generated project.
extern "C" {
bool SDL_IsIPad(void) {
\treturn false;
}

bool SDL_IsAppleTV(void) {
\treturn false;
}
}
'''
    path.write_text(text.rstrip() + "\n" + shim)
    print("[iOS] Applied SDL_IsIPad/SDL_IsAppleTV template shim")
PY

echo "[iOS] Archiving Release for generic iOS device with team $TEAM..."
xcodebuild \
  -project "$XCODEPROJ" \
  -scheme ART-Simulator \
  -configuration Release \
  -destination "generic/platform=iOS" \
  -archivePath "$OUT/$ARCHIVE_NAME" \
  -derivedDataPath "$OUT/DerivedDataRelease" \
  DEVELOPMENT_TEAM="$TEAM" \
  CODE_SIGN_STYLE=Automatic \
  "CODE_SIGN_IDENTITY=Apple Development" \
  -allowProvisioningUpdates \
  -allowProvisioningDeviceRegistration \
  archive > "$OUT/xcodebuild-archive.log" 2>&1

ARCHIVE="$OUT/$ARCHIVE_NAME"
APP="$ARCHIVE/Products/Applications/ART-Simulator.app"
if [ ! -d "$APP" ]; then
  echo "[iOS] Archive app not found: $APP" >&2
  exit 1
fi
codesign --verify --deep --strict "$APP"
if ! cmp -s "$OUT/ART-Simulator.pck" "$APP/ART-Simulator.pck"; then
  echo "[iOS] Archived PCK does not match the freshly exported PCK." >&2
  exit 1
fi

echo "[iOS] Archive ready: $ARCHIVE"
echo "[iOS] App:      $APP"
echo "[iOS] PCK:      $APP/ART-Simulator.pck"
shasum -a 256 "$OUT/ART-Simulator.pck" "$ARCHIVE/Products/Applications/ART-Simulator.app/ART-Simulator.pck"
echo "[iOS] To install on a connected device:"
echo "      xcrun devicectl device install app --device <DEVICE_UDID> \"$APP\""
echo "      xcrun devicectl device process launch --device <DEVICE_UDID> id.co.shr.artsimulator"
