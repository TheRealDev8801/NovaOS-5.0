#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
mapfile -d '' -t FILES < <(find "$ROOT/build" "$ROOT/tools" -type f ! -name '*.pyc' \
  \( -name '*.sh' -o -name '*.py' -o -path "$ROOT/build/overlay/common/usr/local/bin/nova*" \) -print0)

for file in "${FILES[@]}"; do
  IFS= read -r first_line < "$file" || true
  case "$first_line" in
    *bash*|*/sh) bash -n "$file" ;;
    *python3*)
      python3 -c 'import ast, pathlib, sys; ast.parse(pathlib.Path(sys.argv[1]).read_text(), filename=sys.argv[1])' "$file"
      ;;
  esac
done

python3 - "$ROOT" <<'PY'
import json
import pathlib
import sys

root = pathlib.Path(sys.argv[1])
for path in (root / "build/overlay/common/etc/skel/.config/waybar").glob("*.jsonc"):
    json.loads(path.read_text())

theme = root / "build/overlay/common/usr/share/plymouth/themes/nova"
for name in ("aurora.jpg", "bar-bg.png", "bar-fill.png", "nova.plymouth", "nova.script"):
    if not (theme / name).is_file():
        raise SystemExit(f"missing Plymouth asset: {name}")
for index in range(36):
    if not (theme / f"ring-{index}.png").is_file():
        raise SystemExit(f"missing Plymouth animation frame: ring-{index}.png")
PY

TMP="$(mktemp -d)"
trap 'rm -f "$TMP/marker" "$TMP/install.conf" "$TMP/install.log" "$TMP/build.log"; rmdir "$TMP"' EXIT

if bash "$ROOT/build/build-edition.sh" desktop "5.1; touch $TMP/marker" >"$TMP/build.log" 2>&1; then
  echo "Build accepted an invalid version" >&2
  exit 1
fi
[[ ! -e "$TMP/marker" ]] || { echo "Invalid build version executed shell input" >&2; exit 1; }

printf 'PASS=$(touch %s/marker)\nUNKNOWN=1\n' "$TMP" > "$TMP/install.conf"
if [[ $EUID -eq 0 ]]; then
  chmod 600 "$TMP/install.conf"
  NOVA_INSTALL_CONF="$TMP/install.conf" bash "$ROOT/build/overlay/common/usr/local/bin/nova-install" >"$TMP/install.log" 2>&1 || true
else
  command -v sudo >/dev/null || { echo "sudo is required to test installer config parsing" >&2; exit 1; }
  sudo chown root:root "$TMP/install.conf"
  sudo chmod 600 "$TMP/install.conf"
  sudo env NOVA_INSTALL_CONF="$TMP/install.conf" bash "$ROOT/build/overlay/common/usr/local/bin/nova-install" >"$TMP/install.log" 2>&1 || true
fi
grep -q "unknown setting 'UNKNOWN'" "$TMP/install.log" || { echo "Installer did not reject an unknown config setting" >&2; exit 1; }
[[ ! -e "$TMP/marker" ]] || { echo "Installer evaluated its config as shell code" >&2; exit 1; }

echo "Static script, Waybar, Plymouth asset, and installer safety checks passed."
