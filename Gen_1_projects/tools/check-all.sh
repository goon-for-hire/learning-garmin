#!/usr/bin/env bash
# Build every project in this repo for the fenix 8 Solar 51mm, the same way
# VS Code does, and print a summary. Projects with (:test) code are also built
# with --unit-test. Nothing is installed or run; this only compiles.
#
#   tools/check-all.sh                  # uses ~/.garmin/developer_key
#   DEV_KEY=/path/to/key tools/check-all.sh
#
# Send the whole output if anything fails.

set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEVICE="${DEVICE:-fenix8solar51mm}"
KEY="${DEV_KEY:-$HOME/.garmin/developer_key}"
SDK="$(cat "$HOME/.Garmin/ConnectIQ/current-sdk.cfg" 2>/dev/null)"
SDK="${SDK%/}"
JAR="$SDK/bin/monkeybrains.jar"
OUT="$(mktemp -d)"

[ -f "$JAR" ] || { echo "Can't find the SDK (looked for $JAR). Set one with the SDK Manager first."; exit 1; }
[ -f "$KEY" ] || { echo "Can't find your developer key at $KEY. Set DEV_KEY=/path/to/key."; exit 1; }
echo "SDK:    $SDK"
echo "Device: $DEVICE"
echo

failed=0
build() {   # build <project dir> [extra flag]
    local dir="$1" extra="${2:-}" name log
    name="$(basename "$dir")${extra:+ (tests)}"
    log="$OUT/$(basename "$dir")$extra.log"
    if java -Xms1g -Dfile.encoding=UTF-8 -jar "$JAR" \
        -o "$OUT/$(basename "$dir").prg" -f "$dir/monkey.jungle" \
        -y "$KEY" -d "$DEVICE" -w $extra >"$log" 2>&1; then
        printf '  OK    %s\n' "$name"
    else
        printf '  FAIL  %s\n' "$name"
        grep -E 'ERROR' "$log" | sed 's/^/          /'
        failed=$((failed + 1))
    fi
}

for manifest in "$ROOT"/*/manifest.xml; do
    dir="$(dirname "$manifest")"
    build "$dir"
    if grep -rqs '(:test)' "$dir/source"; then
        build "$dir" --unit-test
    fi
done

echo
if [ "$failed" -eq 0 ]; then
    echo "All builds passed."
else
    echo "$failed build(s) failed. Full logs: $OUT"
fi
exit "$failed"
