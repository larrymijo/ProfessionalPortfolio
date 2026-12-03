#!/usr/bin/env bash
# Mirror only the reviewed general CV PDF from its source checkout.
set -euo pipefail

HERE="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SRC="${CV_PDF:?Set CV_PDF to the reviewed general CV PDF}"
DEST="$HERE/cv/Lawrence-Arciniegas-CV.pdf"

if [ ! -f "$SRC" ]; then
  printf 'error: no PDF at %s\nBuild the general CV first, or set CV_PDF.\n' "$SRC" >&2
  exit 1
fi

if [ "$(head -c 4 -- "$SRC")" != '%PDF' ]; then
  printf 'error: %s is not a PDF\n' "$SRC" >&2
  exit 1
fi

mkdir -p -- "$(dirname -- "$DEST")"
cp -- "$SRC" "$DEST"
printf 'Synced %s\n' "$DEST"
