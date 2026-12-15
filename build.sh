#!/bin/sh
set -eu
cd "$(dirname "$0")"
mkdir -p build
sh engrave.sh
python3 prepare.py
xelatex -interaction=nonstopmode -halt-on-error -output-directory=build book.tex > build/typeset.log || { tail -40 build/typeset.log; exit 1; }
if grep 'Missing character:' build/book.log; then exit 1; fi
python3 finish.py
qpdf --check graduate-review-of-tonal-theory.pdf
