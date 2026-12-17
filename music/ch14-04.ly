\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 341\pt }
global = { \key c \minor \time 4/4 }
upper = \absolute { << { g'2 as' | as' bes' | bes' c'' | c'' d'' | d''1 } \\ { c'2 c' | des' d' | es' e' | f' fis' | g'1 } >>\bar "|." }
lower = \absolute { << { es2 es | f f | g g | as a | b1 } \\ { c2 as, | des bes, | es c | f d | g1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
