#!/bin/sh
set -eu

root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
exec "$root/build_masm.sh" modern_shadowing
