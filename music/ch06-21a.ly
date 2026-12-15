\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 274\pt }
global = { \key g \major \time 4/4 }
upper = \absolute { << { b'2 a' | g' g' | fis' g' | a' b' } \\ { g'2 fis' d' e' d' d' d' d' } >> \bar "||"  }
lower = \absolute { << { d'2 c' d' c' a g a g } \\ { g,2 a, b, c d4 c b,2 fis, g, } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
