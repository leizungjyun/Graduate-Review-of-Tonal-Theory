\version "2.24.4"
\include "common.ily"
\paper { indent = 40\pt }
global = { \key fis \minor \time 2/4 \autoBeamOff }
words = \lyricmode { Na -- cket wer -- de ich wie -- der -- um da -- hin -- fah -- ren, }
\score { \new StaffGroup \with { \remove Span_bar_engraver } <<
 \new Staff \with { instrumentName = "Tenor I" } { \clef "treble_8" \omit Staff.TimeSignature \global r4 cis' | cis' cis'8. cis'16 | cis'8 cis'16 cis' cis'8 b[~ | b] a8 gis4 | fis4 }
 \addlyrics { \words }
 \new Staff \with { instrumentName = "Tenor II" } { \clef "treble_8" \global a4 a | a8. a16 a8 a16 a | a8 gis4 fis8 | eis fis4 eis8 | fis4 }
 \addlyrics { Na -- cket wer -- de ich wie -- der -- um da -- hin -- fah -- _ _ ren, }
 \new Staff \with { instrumentName = "Bass" } { \clef bass \global fis4^\markup { \small \override #'(baseline-skip . 1.3) \center-column { \tiny "^" "1" } } fis | fis8. fis16 fis8 fis16 fis | fis8 e4^\markup { \small \override #'(baseline-skip . 1.3) \center-column { \tiny "^" "♮7" } } d8^\markup { \small \override #'(baseline-skip . 1.3) \center-column { \tiny "^" "♮6" } } | cis2^\markup { \small \override #'(baseline-skip . 1.3) \center-column { \tiny "^" "5" } } | fis,4 }
 \addlyrics { \words }
>> }
