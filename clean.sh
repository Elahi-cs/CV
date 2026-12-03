#!/bin/sh
# Delete LaTeX build byproducts (aux, logs, latexmk state) in the repo and
# versions/. PDFs, sources and images are kept.
set -eu
cd "$(dirname "$0")"
find . -type f -not -path './.git/*' \( \
    -name '*.aux' -o -name '*.log' -o -name '*.fls' -o -name '*.fdb_latexmk' \
    -o -name '*.synctex.gz' -o -name '*.out' -o -name '*.toc' -o -name '*.nav' \
    -o -name '*.snm' -o -name '*.bbl' -o -name '*.blg' -o -name '*.bcf' \
    -o -name '*.run.xml' -o -name '*.xdv' \
  \) -print -delete
