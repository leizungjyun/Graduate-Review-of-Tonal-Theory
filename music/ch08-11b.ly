\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 370\pt }
global = { \omit Staff.TimeSignature \key g \major }
upper = \absolute { << { g'4 fis' g' g' | g' fis' g'2 \bar "||" \key c \minor c'' bes' | as' g'4 f' | <c' es'>1 } \\ { d'4 d' e' e' d'2 d' g' g' f' d' s1 } >> \bar "||"  }
lower = \absolute { << { b4 b b c' b a b2 \key c \minor es' es' c' b <c g>1 } \\ { g,4 b, e, a, d,2 g, c es f g s1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
