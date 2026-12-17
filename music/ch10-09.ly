\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 459\pt }
global = {  }
upper = \absolute { << { g'4 a' a' b' | b' c'' c'' b' | <g' c''>1 } \\ { e'4 e' f' f' g' g' a' g' s1 } >> \bar "||" \key c \minor << { g'4 as' as' bes' | bes' c'' c'' b' | <g' c''>1 } \\ { es'4 es' f' f' g' g' as' g' s1 } >> \bar "||"  }
lower = \absolute { << { c'4 a d' b e' c' f' d' <c e'>1 } \\ { c4 c d d e e f g s1 } >> \bar "||" \key c \minor << { c'4 as d' bes es' c' f' d' <c es'>1 } \\ { c4 c d d es es f g s1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
