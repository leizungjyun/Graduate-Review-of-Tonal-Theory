# Graduate Review of Tonal Theory

Steven G. Laitz and Christopher Bartlette, Oxford University Press, 2010.
The scan identified by `scan.sha256` supplies the text and notation. Bibliographic checks are cited in ERRATA.md.
The PDF retains all 296 leaves in scan order. Printed page 1 is PDF page 21.

## Working edition

This is an incomplete transcription. The pages in `pages/` use absolute
coordinates in PDF points from the top left. A page with an `art` command
still uses an image for material awaiting transcription or for original
photographic artwork. OCR lines require comparison, especially accidentals,
roman numerals, small headings, and tables. The scan layer can retain
fragments or lose marks near text boundaries. Consult the supplied PDF
when a reading is doubtful.

The introduction has editable music in `music/01.ly` through `music/12.ly`.
Some slurs, analytical lines, brackets, icons and expression marks still need
review. The source prints 26 at the pickup in Example 11 and 27 at the
corresponding opening in Example 12. The two labels are retained.
Example 5B starts with a pickup before the first complete bar numbered 42.
The edition and the scan differ in spacing, typeface and note layout.

The notation in Chapters 1–15 is in the files prefixed with ch01 through ch15. Appendix A is typeset through Example A.22. Appendices B–D use LaTeX for the glossaries, tables and DVD listings. Source corrections are recorded in ERRATA.md. The grace notes and chromatic pitches
in measures 4–8 of Example 3.7A warrant another check at high magnification.

## Build

Use Python 3.12 with the packages in requirements.txt, XeLaTeX with TeX Gyre
Pagella, LilyPond 2.24.4 and qpdf. With the virtual environment activated
and the executables on PATH, run `./build.sh`. The committed page sources
and music suffice for the build. The original scan is needed only for review.
The output is `graduate-review-of-tonal-theory.pdf`. Build products include
contact sheets in `build/`. The build checks score compilation, navigation,
page count, page sizes, rendering and PDF integrity. These tests do not
certify musical or textual accuracy.

`coverage.tsv` maps PDF leaves to labels, positioned text, score files
and remaining image layers. Its proof column is conservative. An
unreviewed page stays pending even when it passes the rendering checks.
`sections.tsv` supplies bookmarks. For visual comparison, run
`python proof.py scan 23,2` or `python proof.py graduate-review-of-tonal-theory.pdf 23,2`.
The outputs go to /tmp/page23.png. A clip can be appended as four
comma-separated coordinates. `extract.py` documents the initial OCR
import. Do not regenerate manually edited pages from it.

Chapter 1 uses LilyPond sources prefixed with ch01, including 15 key
signatures for the circle of fifths. Example 1.13 is a LaTeX table. The
keyboard and arrows use TikZ. Original workbook and recording pictograms
have not yet been recreated. Use the individual page text and score
variables to make corrections. The preview command
`sh preview.sh 36 37 38` builds selected pages from prepared scores.
The proof notes in review.tsv are inclusive ranges of PDF page numbers.
