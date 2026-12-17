\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 357\pt }
global = {  }
upper = \absolute { << { e''4 d'' c'' b' | a' g' g'2 } \\ { g'4 g' e' e' c' b c'2 } >> \bar "||" \key c \minor << { es''4 d'' c'' bes' | as' g' g'2 } \\ { g'4 g' es' es' c' b c'2 } >> \bar "||"  }
lower = \absolute { << { c'4 b a g f f e2 } \\ { c4 g, a, e, f, g, c2 } >> \bar "||" \key c \minor << { c'4 bes as g f f es2 } \\ { c4 g, as, es, f, g, c2 } >> \bar "||"  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
