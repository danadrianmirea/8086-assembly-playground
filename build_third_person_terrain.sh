#!/bin/sh
# Linux cross-build for third_person_terrain.asm.
# Assembles with LLVM's MASM-compatible llvm-ml and links a Windows PE with
# lld-link against MinGW-w64 import libraries. Run the result with Wine.
set -eu

root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$root"

if [ "${1:-}" = rebake ] || [ ! -f data/character_poses.bin ]; then
    command -v blender >/dev/null 2>&1 || {
        printf 'error: blender not found (needed to bake data/character_poses.bin)\n' >&2
        exit 1
    }
    blender -b --factory-startup --disable-autoexec --python-exit-code 1 -P bake_character.py
fi

exec ./build_masm.sh third_person_terrain terrain_physics.inc
