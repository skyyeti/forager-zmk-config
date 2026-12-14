#!/bin/bash
# Redraws docs/images/*.svg from config/forager.keymap with keymap-drawer.
# Needs Docker and network access. Run it after any keymap change.
set -euo pipefail

repo="$(cd "$(dirname "$0")/.." && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

# The key positions come from the Forager module's physical layout.
curl -fsSL -o "$work/forager.dtsi" \
    https://raw.githubusercontent.com/carrefinho/forager-zmk-module/main/boards/shields/forager/forager.dtsi

docker run --rm --user "$(id -u):$(id -g)" -e HOME=/work \
    -v "$work:/work" -v "$repo:/repo" -w /repo python:3.12-slim bash -c '
        set -e
        pip install --user -q --disable-pip-version-check keymap-drawer==0.23.0
        export PATH=/work/.local/bin:$PATH
        cfg=docs/keymap-drawer.yaml
        keymap -c $cfg parse -c 10 -z config/forager.keymap -o /work/keymap.yaml
        draw() { keymap -c $cfg draw -d /work/forager.dtsi -s "$1" -o "docs/images/$2.svg" /work/keymap.yaml; }
        draw "Base" base
        draw "Fn+Num" fn-num
        draw "Sym+Nav" sym-nav
        draw "Gaming+BT" gaming-bt
    '
ls -l "$repo"/docs/images/*.svg
