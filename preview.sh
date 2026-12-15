#!/bin/sh
set -eu
mkdir -p build
python3 - "$@" <<'PY'
from pathlib import Path
import sys
doc=Path("book.tex").read_text()
order="".join("\\input{pages/%03d}\n"%int(i) for i in sys.argv[1:])
Path("build/preview.tex").write_text(doc.replace(r"\input{build/order}",order))
PY
xelatex -interaction=nonstopmode -halt-on-error -output-directory=build build/preview.tex > build/preview.out || { tail -20 build/preview.out; exit 1; }
python3 - "$@" <<'PY'
import pymupdf as f,sys
doc=f.open('build/preview.pdf')
assert len(doc)==len(sys.argv)-1
for p,n in zip(doc,sys.argv[1:]):p.get_pixmap().save(f'/tmp/out{n}.png')
PY
