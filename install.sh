#!/usr/bin/env bash
# 젬짱 Codex Pet 설치 (macOS / Linux)
set -e
DEST="${CODEX_HOME:-$HOME/.codex}/pets/gemjjang"
SRC="$(cd "$(dirname "$0")" && pwd)/pets/gemjjang"

mkdir -p "$DEST"
cp "$SRC/pet.json" "$SRC/spritesheet.webp" "$DEST/"

echo "✅ 설치 완료: $DEST"
echo "Codex 데스크톱 → Settings → Appearance → Pets → 젬짱 선택 → /pet 으로 소환"
