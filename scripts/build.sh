#!/usr/bin/env bash
# tikz-patent: FILE.tex -> FILE.pdf + FILE-N.png (150dpi), aux 정리
set -e
f="${1%.tex}"; d="$(dirname "$f")"; b="$(basename "$f")"
cd "$d"
lualatex -interaction=nonstopmode "$b.tex" >/dev/null
pdftoppm -png -r 150 "$b.pdf" "$b"
rm -f "$b.aux" "$b.log"
echo "built: $d/$b.pdf $(ls "$b"*.png | tr '\n' ' ')"
