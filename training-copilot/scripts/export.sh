#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")"/.. && pwd)"
DIST_DIR="$ROOT_DIR/dist"
mkdir -p "$DIST_DIR"

command -v pandoc >/dev/null 2>&1 || {
  echo "Pandoc nie jest zainstalowany. Spróbuj: sudo apt-get update -y && sudo apt-get install -y pandoc" >&2
  exit 1
}

pandoc -s -o "$DIST_DIR/Participant-Workbook.docx" "$ROOT_DIR/workbook/participant-workbook.md"
pandoc -s -o "$DIST_DIR/Trainer-Guide.docx" "$ROOT_DIR/trainer/trainer-guide.md"
pandoc -s -o "$DIST_DIR/Slides.pptx" "$ROOT_DIR/slides/slides.md"
pandoc -s -o "$DIST_DIR/Karta-Promptu.docx" "$ROOT_DIR/assets/templates/karta_promptu.md"

echo "Pliki wyeksportowane do: $DIST_DIR"

