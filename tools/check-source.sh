#!/usr/bin/env bash
set -euo pipefail

if (( $# != 4 )); then
    echo "Usage: bash tools/check-source.sh ECJ_JAR ANDROID_JAR AAPT2 REFERENCE_APK" >&2
    exit 2
fi
ecj_jar="$(realpath "$1")"
android_jar="$(realpath "$2")"
aapt2="$(realpath "$3")"
reference_apk="$(realpath "$4")"
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
staging="$(mktemp -d)"
trap 'rm -rf -- "$staging"' EXIT
mkdir -p "$staging/generated" "$staging/classes" "$staging/sdk"
ln -s "$aapt2" "$staging/sdk/aapt2"

for name in glass_opacity paper_dots; do
    rustc --edition=2021 --test "$repo/src/rust/$name.rs" -o "$staging/test-$name"
    "$staging/test-$name"
done
rustc --edition=2021 "$repo/src/rust/glass_opacity.rs" -o "$staging/glass-opacity"
"$staging/glass-opacity" > "$staging/generated/GlassOpacity.java"

"$aapt2" dump resources "$reference_apk" > "$staging/resources.txt"
python3 "$repo/tools/themes27.py" "$staging" "$staging/sdk" "$android_jar" "$staging/resources.txt"
python3 "$repo/tools/settings-copy33.py" "$staging" "$aapt2" "$staging/resources.txt" "$reference_apk"

mapfile -d '' -t java_sources < <(find "$repo/tests/compile-stubs" "$staging/generated" -name '*.java' -print0)
while IFS= read -r source; do
    java_sources+=("$repo/src/java/$source")
done < "$repo/src/java/v33-files.txt"
java -jar "$ecj_jar" -1.8 -proc:none -classpath "$android_jar" -d "$staging/classes" "${java_sources[@]}"
