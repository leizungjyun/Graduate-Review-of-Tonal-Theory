\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 204\pt }
global = { \key g \minor \time 4/4 }
upper = \absolute { << { bes'4 a' a'2 | g'1 } \\ { g'4 g' fis'2 | d'1 } >> \bar "||"  }
lower = \absolute { << { d'4 cis' c'!2 | bes1 } \\ { g4 es d2 | g1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
