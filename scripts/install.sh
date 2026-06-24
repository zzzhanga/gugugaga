#!/usr/bin/env sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
REPO_ROOT=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)
PET_DIR="${CODEX_HOME:-$HOME/.codex}/pets/gugu-gaga"

mkdir -p "$PET_DIR"
cp "$REPO_ROOT/pet.json" "$PET_DIR/pet.json"
cp "$REPO_ROOT/spritesheet.webp" "$PET_DIR/spritesheet.webp"

printf 'Installed gugu-gaga to %s\n' "$PET_DIR"
printf 'Restart or refresh Codex to load the pet.\n'
