# Graduate Review of Tonal Theory

Steven G. Laitz and Christopher Bartlette, Oxford University Press, 2010.

Open [the typeset book](graduate-review-of-tonal-theory.pdf). It preserves
the 296 leaves in the order of the scan identified in [scan.sha256](scan.sha256).
Printed page 1 is PDF page 21. Bookmarks, contents and index entries link
into the book. Index ranges open at the first page.

## Editorial scope

The introduction, Chapters 1–15, Appendices A–D and index are typeset.
[ERRATA.md](ERRATA.md) records changes to the printed readings, including
the E-major correction in Example 3.7A on printed page 43. The text and
notation were reconstructed from this scan. External references used for
bibliographic checks are cited alongside the relevant corrections.

LaTeX positions text and diagrams. The music uses LilyPond with some
analytical stems, slurs, ties and labels drawn in TikZ. The two covers,
the workbook illustration in the advertisement on PDF page 4, the
disc sleeve and the barcode are reproduced from the scan. The PDF
reproduces the DVD listings. It contains no recordings.

The second note-by-note comparison against the scan covers the introduction,
Chapters 1–15 and Appendix A. [PROOFREAD.md](PROOFREAD.md) records the
corrections and uncertain readings. Spacing, typefaces and note layout
differ from print. The following readings have been retained for review.

- In the introduction, Example 5B has a pickup before the bar marked 42.
  The corresponding openings of Examples 11 and 12 carry different labels
  in print, 26 and 27 respectively.
- Example 4.2 retains the printed catalogue reference K. 144. The attribution
  has not been established independently.
- On printed page 87 the discussion of Example 6.24 reads “does fit” in
  the scan. The generic label EC suggests that “does not fit” may have
  been intended, but the reading is uncertain.

## Build and review

Use Python 3.12 with the packages in requirements.txt, XeLaTeX with TeX Gyre
Pagella, LilyPond 2.24.4 and qpdf. With the virtual environment activated
and the executables on PATH, run `./build.sh`. The source scan is needed
only for comparison. The build compiles notation with warnings treated as
errors, checks for missing text glyphs, renders each page and tests page
dimensions, navigation and PDF integrity. It writes contact sheets to
`build/`. These tests cannot certify pitch or textual accuracy.

- [coverage.tsv](coverage.tsv) maps each PDF page to its folio, text
  entries, embedded scores, image use and review status.
  [review.tsv](review.tsv) lists inclusive PDF page ranges.
  [sections.tsv](sections.tsv) checks the main bookmark destinations.
  [finish.py](finish.py) uses the printed contents to nest chapters, sections
  and subsections under the four parts and to group the appendices.
- Each file in `pages/` uses coordinates in PDF points from the top left.
  The fourth argument of a score box gives its height and the second
  gives its lower edge. The last argument identifies its LilyPond file
  in `music/`. The introduction uses names starting with 01 through 12,
  chapters use ch01 through ch15 and Appendix A uses appA.
- After the full build, `sh preview.sh 63 74` renders selected leaves.
  Compare `python proof.py scan 63,3,15,457,481,593` with
  `python proof.py graduate-review-of-tonal-theory.pdf 63,3,15,457,481,593`.
  Each writes /tmp/page63.png. The last four coordinates are optional.
- `extract.py` documents the initial OCR import. Running it again would
  overwrite manually edited pages.
