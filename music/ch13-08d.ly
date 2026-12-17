\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 398\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { << { g'2 g' g' g' \bar "||" e' f' g' f' d'1 } \\ { e'2 es' f' e'? \bar "||" c' d' es' d' b1 } >> \bar "||"  }
lower = \absolute { << { c'2 bes b? c' g bes bes as g1 } \\ { c2 es d c c bes, es f s1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
