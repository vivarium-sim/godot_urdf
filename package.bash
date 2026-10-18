#!/usr/bin/env bash
SCRIPT_PATH="$(dirname "$0")"
BASE_PATH=$(realpath $SCRIPT_PATH)

set -euo pipefail

BUILD="$(mktemp -d)"

mkdir -p "$BUILD/addons/godot_urdf"

cd $BASE_PATH
cp -r ./ui ./urdf_data ./urdf_godot *.gd *.gd.uid README.md plugin.cfg LICENSE $BUILD/addons/godot_urdf

cd $BUILD
zip -r godot_urdf.zip ./addons
mv $BUILD/godot_urdf.zip $BASE_PATH

rm -Rf $BUILD