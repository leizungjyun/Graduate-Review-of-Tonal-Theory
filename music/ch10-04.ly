\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 285\pt }
global = {  }
upper = \absolute { << { e'4 f' d' e' | c' d' b c' } \\ { c'4 c' b b a a g g } >> \bar "||"  }
lower = \absolute { << { g4 f f e e d d e } \\ { c4 a, b, g, a, f, f, e, } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
