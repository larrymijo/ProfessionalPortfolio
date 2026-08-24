#!/usr/bin/env bash
# Copy the compiled CV from the CV repo into this site.
#
# Run after rebuilding main.pdf in the CV repo:
#   ./sync-cv.sh
#
# Override the source location if your CV repo lives elsewhere:
#   CV_REPO=/path/to/CV ./sync-cv.sh

set -euo pipefail

CV_REPO="${CV_REPO:-$(dirname "$0")/../CV}"
SRC="$CV_REPO/main.pdf"
DEST="$(dirname "$0")/cv/Lawrence-Arciniegas-CV.pdf"

if [ ! -f "$SRC" ]; then
  echo "error: no PDF at $SRC" >&2
  echo "       build it first (latexmk -pdf main.tex) or set CV_REPO." >&2
  exit 1
fi

# Refuse to publish something that is not actually a PDF.
if [ "$(head -c 4 "$SRC")" != "%PDF" ]; then
  echo "error: $SRC is not a PDF" >&2
  exit 1
fi

mkdir -p "$(dirname "$DEST")"
cp "$SRC" "$DEST"

echo "synced $(du -h "$DEST" | cut -f1) -> ${DEST#./}"
echo "source last modified: $(date -r "$SRC" '+%Y-%m-%d %H:%M')"
