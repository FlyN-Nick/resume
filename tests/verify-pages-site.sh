#!/usr/bin/env sh
set -eu
test -f pages-dist/index.html
test -s pages-dist/index.pdf
grep -F 'data="index.pdf"' pages-dist/index.html
grep -F 'Download résumé (PDF)' pages-dist/index.html
# Edition PDFs are published by exact URL only; the root page must not link them.
ls pages-dist/nicholas-assaderaghi-resume-masters-[0-9]*.pdf
ls pages-dist/nicholas-assaderaghi-resume-masters-mobile-*.pdf
if grep -Fq 'masters' pages-dist/index.html; then
  printf '%s\n' 'error: root page must not link the master’s editions' >&2
  exit 1
fi
