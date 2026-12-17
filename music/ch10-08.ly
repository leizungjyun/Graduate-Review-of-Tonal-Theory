\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 246\pt }
global = {  }
upper = \absolute { << { g'4 a' a' b' | b' a' g' f' | <c' e'>1 } \\ { e'4 e' f' f' g' f' e' d' s1 } >> \bar "||"  }
lower = \absolute { << { c'4 c' d' d' e' c' c' b <c c'>1 } \\ { c4 a, d b, e f g g, s1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
