#!/usr/bin/env bash
# 把 ring_src/RingPicker.java 编成 smali/com/keymouse/tool/RingPicker*.smali。
# 改了 ring_src/RingPicker.java 之后跑一次，再正常构建 APK。
# 需要: javac(8+)、dx 和 baksmali (apt install dalvik-exchange libandroid-23-java smali)
set -euo pipefail
cd "$(dirname "$0")/.."
ANDROID_JAR="${ANDROID_JAR:-/usr/share/java/com.android.android-23.jar}"
DX="${DX:-/usr/lib/android-sdk/build-tools/debian/dx}"
OUT="$(mktemp -d)"
trap 'rm -rf "$OUT"' EXIT

mkdir -p "$OUT/cls"
# stubs/ 里的 PosDot 只用来通过编译，不进 dex
javac --release 8 -Xlint:-options -encoding UTF-8 -cp "$ANDROID_JAR" -d "$OUT/cls" \
    ring_src/stubs/com/keymouse/tool/PosDot.java ring_src/RingPicker.java
rm -f "$OUT/cls/com/keymouse/tool/PosDot.class"
"$DX" --dex --output="$OUT/ring.dex" "$OUT/cls"
baksmali d "$OUT/ring.dex" -o "$OUT/smali"

rm -f smali/com/keymouse/tool/RingPicker*.smali
cp "$OUT"/smali/com/keymouse/tool/RingPicker*.smali smali/com/keymouse/tool/
ls -la smali/com/keymouse/tool/RingPicker*.smali
