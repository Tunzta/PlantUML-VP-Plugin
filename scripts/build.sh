#!/usr/bin/env bash
set -euo pipefail

VP_LIB="${VP_LIB:-/opt/VisualParadigm/lib}"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CP="$VP_LIB/*:$ROOT/lib/plantuml.jar"
BUILD="$ROOT/build"
CLASSES="$BUILD/classes"
STAGE="$BUILD/plugin-plantuml-vp-sequence-fix"

rm -rf "$BUILD"
mkdir -p "$CLASSES"

find "$ROOT/src" -name '*.java' -print0 \
  | xargs -0 javac --release 8 -encoding UTF-8 -cp "$CP" -d "$CLASSES"

mkdir -p "$STAGE/classes"
cp "$ROOT/plugin.xml" "$STAGE/"
cp -R "$ROOT/icons" "$STAGE/"
cp -R "$ROOT/lib" "$STAGE/"
cp -R "$CLASSES/." "$STAGE/classes/"

# vp expects one plugin folder at the zip root, not loose files
(cd "$BUILD" && zip -r "plugin-plantuml-vp-sequence-fix.zip" "plugin-plantuml-vp-sequence-fix")
echo "Built: $BUILD/plugin-plantuml-vp-sequence-fix.zip"
