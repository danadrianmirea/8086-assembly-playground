#!/bin/sh
# Linux cross-build for third_person_terrain.asm.
# Assembles with LLVM's MASM-compatible llvm-ml and links a Windows PE with
# lld-link against MinGW-w64 import libraries. Run the result with Wine.
set -eu

root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$root"

die() {
    printf 'error: %s\n' "$*" >&2
    exit 1
}

find_tool() {
    for name in "$@"; do
        if command -v "$name" >/dev/null 2>&1; then
            command -v "$name"
            return 0
        fi
    done
    return 1
}

if [ "${1:-}" = rebake ] || [ ! -f data/character_poses.bin ]; then
    blender=$(find_tool blender) || die "blender not found (needed to bake data/character_poses.bin)"
    "$blender" -b --factory-startup --disable-autoexec --python-exit-code 1 -P bake_character.py
fi

llvm_ml=$(find_tool llvm-ml-18 llvm-ml llvm-ml-19 llvm-ml-20) ||
    die "llvm-ml not found. Install it with: sudo apt install llvm-18"
lld_link=$(find_tool lld-link-18 lld-link lld-link-19 lld-link-20) ||
    die "lld-link not found. Install it with: sudo apt install lld-18"

mingw_libdir=${MINGW_LIBDIR:-/usr/x86_64-w64-mingw32/lib}
[ -d "$mingw_libdir" ] ||
    die "MinGW-w64 import libraries not found at $mingw_libdir. Install them with: sudo apt install mingw-w64"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# llvm-ml 18 is missing a few MASM directives used by the sources, so prepare
# copies in a scratch directory:
#   - PROTO -> EXTERN name:PROC
#   - drop includelib (the libraries are passed to lld-link explicitly)
#   - .const -> .data
#   - "name LABEL BYTE" -> "name:"
#   - evaluate constant expression counts in "TYPE expr DUP (...)"
#   - "lea reg, symbol" -> "lea reg, [rip + symbol]" (llvm-ml emits a
#     32-bit absolute address for labels/PROCs without the explicit RIP form)
python3 -I - "$root" "$tmp" <<'PY'
import ast, operator, os, re, sys

src, out = sys.argv[1], sys.argv[2]


def eval_expr(expr, env):
    s = expr.strip()
    s = re.sub(r'\b([0-9][0-9A-Fa-f]*)[hH]\b', lambda m: str(int(m.group(1), 16)), s)
    s = re.sub(r'\b([01]+)[bB]\b', lambda m: str(int(m.group(1), 2)), s)
    try:
        node = ast.parse(s, mode='eval').body
    except Exception:
        return None

    def ev(n):
        if isinstance(n, ast.Constant) and isinstance(n.value, int):
            return n.value
        if isinstance(n, ast.Name):
            if n.id in env:
                return env[n.id]
            raise ValueError
        if isinstance(n, ast.UnaryOp):
            v = ev(n.operand)
            if isinstance(n.op, ast.USub):
                return -v
            if isinstance(n.op, ast.UAdd):
                return v
            if isinstance(n.op, ast.Invert):
                return ~v
            raise ValueError
        if isinstance(n, ast.BinOp):
            a, b = ev(n.left), ev(n.right)
            ops = {
                ast.Add: operator.add, ast.Sub: operator.sub,
                ast.Mult: operator.mul, ast.Div: operator.floordiv,
                ast.Mod: operator.mod, ast.LShift: operator.lshift,
                ast.RShift: operator.rshift, ast.BitAnd: operator.and_,
                ast.BitOr: operator.or_, ast.BitXor: operator.xor,
            }
            if type(n.op) in ops:
                return ops[type(n.op)](a, b)
        raise ValueError

    try:
        return ev(node)
    except Exception:
        return None


type_re = re.compile(
    r'^(\s*[A-Za-z_]\w*\s+(?:BYTE|WORD|DWORD|QWORD|REAL4|REAL8)\s+)'
    r'(.+?)\s+DUP\s*(\(.*\))\s*$', re.I)
equ_re = re.compile(r'^\s*([A-Za-z_]\w*)\s+EQU\s+(.+?)\s*(;.*)?$', re.I)


def preprocess(text):
    env = {}
    lines = []
    for line in text.splitlines():
        code = line.split(';')[0]
        m = equ_re.match(code)
        if m:
            value = eval_expr(m.group(2), env)
            if value is not None:
                env[m.group(1)] = value
            lines.append(line)
            continue

        m = re.match(r'\s*([A-Za-z_]\w*)\s+PROTO\b', line)
        if m:
            lines.append('EXTERN %s:PROC' % m.group(1))
            continue
        if re.match(r'\s*includelib\b', line, re.I):
            continue
        if re.match(r'\s*\.const\b', line, re.I):
            lines.append(re.sub(r'(?i)^(\s*)\.const\b', r'\1.data', line))
            continue
        m = re.match(
            r'^(\s*)([A-Za-z_]\w*)\s+LABEL\s+(BYTE|WORD|DWORD|QWORD|REAL4|REAL8)\s*$',
            line, re.I)
        if m:
            lines.append('%s%s:' % (m.group(1), m.group(2)))
            continue
        m = re.match(
            r'^(\s*lea\s+[A-Za-z0-9]+\s*,\s*)([A-Za-z_]\w*)(\s*(?:;.*)?)$',
            line, re.I)
        if m:
            lines.append('%s[rip + %s]%s' % (m.group(1), m.group(2), m.group(3)))
            continue
        m = type_re.match(line)
        if m:
            count = m.group(2).strip()
            if not re.fullmatch(r'\d+', count):
                value = eval_expr(count, env)
                if value is not None:
                    line = '%s%d DUP %s' % (m.group(1), value, m.group(3))
        lines.append(line)
    return '\n'.join(lines) + '\n'


for name in ('third_person_terrain.asm', 'terrain_physics.inc'):
    with open(os.path.join(src, name), 'r') as f:
        prepared = preprocess(f.read())
    with open(os.path.join(out, name), 'w') as f:
        f.write(prepared)
PY

libdir="$tmp/libs"
mkdir -p "$libdir"
for lib in kernel32 user32 gdi32 opengl32 ucrt gdiplus; do
    src_lib="$mingw_libdir/lib$lib.a"
    [ -f "$src_lib" ] || die "missing import library $src_lib (install mingw-w64)"
    ln -s "$src_lib" "$libdir/$lib.lib"
done

(cd "$tmp" && "$llvm_ml" -m64 /c "/Fo$tmp/third_person_terrain.obj" third_person_terrain.asm)

"$lld_link" \
    /subsystem:windows \
    /entry:main \
    "/libpath:$libdir" \
    "/out:$root/third_person_terrain.exe" \
    "$tmp/third_person_terrain.obj" \
    kernel32.lib user32.lib gdi32.lib opengl32.lib ucrt.lib gdiplus.lib

printf 'Built %s\n' "$root/third_person_terrain.exe"
