#!/usr/bin/env bash
# Build the PiP-patched NetMirror APK.
#
#   ./build.sh /path/to/NetMirror_3.1.apk [apktool.jar] [uber-apk-signer.jar]
#
# Needs: java (JDK/JRE 17), apktool 2.11.1, uber-apk-signer 1.3.0.
set -euo pipefail

APK="${1:?usage: build.sh <NetMirror_3.1.apk> [apktool.jar] [uber-apk-signer.jar]}"
APKTOOL="${2:-apktool.jar}"
SIGNER="${3:-uber-apk-signer.jar}"

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORK="$(pwd)/pip_build"
OUT="$(pwd)/NetMirror_3.1_pip.apk"

rm -rf "$WORK"
mkdir -p "$WORK"

echo "== decode"
java -jar "$APKTOOL" d -f -o "$WORK/dec" "$APK"

echo "== apply patch"
python3 "$DIR/apply_patch.py" "$WORK/dec"

echo "== build"
java -jar "$APKTOOL" b "$WORK/dec" -o "$OUT"

echo "== sign"
java -jar "$SIGNER" --apks "$OUT" --out "$WORK"

echo "== done:"
ls -la "$WORK"/*aligned-debugSigned.apk
