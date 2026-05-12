#!/usr/bin/env bash
# Convert one or more Markdown files to self-contained HTML for human reading.
#
# Usage:
#   md2html.sh [--open] [--out-dir DIR] FILE.md [FILE2.md ...]
#
# Options:
#   --open            After conversion, open all outputs in Google Chrome.
#   --out-dir DIR     Write outputs to DIR instead of next to each source file.
#
# Requires: pandoc.
# The shared stylesheet at ../assets/style.css is embedded into every output
# via pandoc's --embed-resources, so each HTML is portable.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
STYLE_PATH="$SKILL_DIR/assets/style.css"

if ! command -v pandoc >/dev/null 2>&1; then
  echo "Error: pandoc not found. Install with: sudo apt install pandoc" >&2
  exit 1
fi
if [[ ! -f "$STYLE_PATH" ]]; then
  echo "Error: stylesheet missing at $STYLE_PATH" >&2
  exit 1
fi

OPEN_AFTER=0
OUT_DIR=""
INPUTS=()

while [[ $# -gt 0 ]]; do
  case "$1" in
    --open) OPEN_AFTER=1; shift ;;
    --out-dir) OUT_DIR="$2"; shift 2 ;;
    -h|--help) sed -n '2,/^$/p' "$0" | sed 's/^# \?//'; exit 0 ;;
    --) shift; while [[ $# -gt 0 ]]; do INPUTS+=("$1"); shift; done ;;
    -*) echo "Unknown option: $1" >&2; exit 2 ;;
    *) INPUTS+=("$1"); shift ;;
  esac
done

if [[ ${#INPUTS[@]} -eq 0 ]]; then
  echo "Error: no input files. Usage: md2html.sh [--open] [--out-dir DIR] FILE.md ..." >&2
  exit 2
fi

if [[ -n "$OUT_DIR" ]]; then
  mkdir -p "$OUT_DIR"
fi

OUTPUTS=()
for src in "${INPUTS[@]}"; do
  if [[ ! -f "$src" ]]; then
    echo "Skipping (not a file): $src" >&2
    continue
  fi
  base="$(basename "$src" .md)"
  if [[ -n "$OUT_DIR" ]]; then
    out="$OUT_DIR/$base.html"
  else
    out="$(dirname "$src")/$base.html"
  fi
  title="$base"
  pandoc "$src" \
    --from gfm \
    --to html5 \
    --standalone \
    --embed-resources \
    --metadata title="$title" \
    --css "$STYLE_PATH" \
    -o "$out"
  echo "wrote: $out"
  OUTPUTS+=("$out")
done

if [[ "$OPEN_AFTER" -eq 1 && ${#OUTPUTS[@]} -gt 0 ]]; then
  if command -v google-chrome >/dev/null 2>&1; then
    google-chrome "${OUTPUTS[@]}" >/dev/null 2>&1 &
    disown
    echo "opened ${#OUTPUTS[@]} file(s) in Chrome"
  else
    echo "Warning: google-chrome not found; skipping --open" >&2
  fi
fi
