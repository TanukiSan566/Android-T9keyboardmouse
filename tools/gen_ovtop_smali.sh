#!/usr/bin/env bash
# 把 ovtop_src/OvTop.java 编成 smali/com/keymouse/tool/OvTop*.smali (和 gen_ring_smali.sh 同一套工具)。
set -euo pipefail
cd "$(dirname "$0")/.."
ANDROID_JAR="${ANDROID_JAR:-/usr/share/java/com.android.android-23.jar}"
DX="${DX:-/usr/lib/android-sdk/build-tools/debian/dx}"
OUT="$(mktemp -d)"
trap 'rm -rf "$OUT"' EXIT
mkdir -p "$OUT/cls"
javac --release 8 -Xlint:-options -encoding UTF-8 -cp "$ANDROID_JAR" -d "$OUT/cls" \
    ovtop_src/stubs/com/keymouse/tool/*.java ovtop_src/OvTop.java
rm -f "$OUT/cls/com/keymouse/tool/PosDot.class" "$OUT/cls/com/keymouse/tool/CursorHit.class" "$OUT/cls/com/keymouse/tool/CursorA11yService.class"
"$DX" --dex --output="$OUT/ovtop.dex" "$OUT/cls"
baksmali d "$OUT/ovtop.dex" -o "$OUT/smali"
rm -f smali/com/keymouse/tool/OvTop*.smali
cp "$OUT"/smali/com/keymouse/tool/OvTop*.smali smali/com/keymouse/tool/
ls -la smali/com/keymouse/tool/OvTop*.smali
