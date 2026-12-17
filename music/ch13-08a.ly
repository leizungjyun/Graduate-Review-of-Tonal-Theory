\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 398\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { << { g'2 g' f' e' \bar "||" g' g' f' f' e'1 } \\ { e'2 es' d' c' \bar "||" e' es' d' b? c'1 } >> \bar "||"  }
lower = \absolute { << { c'2 bes b! c' c' bes as g <c g>1 } \\ { c2 es g c c es f g s1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
