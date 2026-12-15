#!/bin/sh
# Run the Windows build of third_person_terrain.exe under Wine.
set -eu

root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$root"

exe=third_person_terrain.exe
[ -f "$exe" ] || {
    printf 'error: %s not found. Run build_third_person_terrain.sh first.\n' "$exe" >&2
    exit 1
}

if command -v wine >/dev/null 2>&1; then
    runner=wine
elif command -v wine64 >/dev/null 2>&1; then
    runner=wine64
else
    printf 'error: wine not found. Install it with: sudo apt install wine64\n' >&2
    exit 1
fi

exec "$runner" "$exe" "$@"
