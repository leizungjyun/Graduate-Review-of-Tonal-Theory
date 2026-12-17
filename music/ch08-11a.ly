\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 372\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { << { c''2 b' | a' g' | <e' g'>1 \bar "||" c''2 c'' | b' a' | g' f' | <c' e'>1 } \\ { g'2 g' f' d' s1 g'2 a' g' f' e' d' s1 } >> \bar "||"  }
lower = \absolute { << { e'2 e' c' b <c c'>1 e'2 e' e' c' c' b <c g>1 } \\ { c2 e f g s1 c2 a, e, f, g,1 s } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
