\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 240\pt }
global = {  }
upper = \absolute { << { e''4 d'' c'' b' | a' g' a' b' | <g' c''>1 } \\ { c''4 g' a' e' f' c' f' f' s1 } >> \bar "||"  }
lower = \absolute { << { g'4 g' e' e' | c' c' c' d' | <c e'>1 } \\ { c'4 b a g f e f d s1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #17 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
