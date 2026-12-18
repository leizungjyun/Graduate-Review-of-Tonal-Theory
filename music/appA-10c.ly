\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 421\pt }
global = { \key g \minor \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { g'4\trill bes' c'' es' | f'\trill a' bes' d' | es'\trill g' a' c' | d'\trill fis' g' g }
lower = \absolute { bes,8[ d g f] es[ d c bes,] | a,[ c f es] d[ c bes, a,] | g,[ bes, es d] c[ bes, a, g,] | fis,[ a, d c] bes,[ a,] g,4 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
