\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 460\pt }
global = { \omit Staff.TimeSignature \key c \minor  }
upper = \absolute { << { c''2 d'' | es'' d'' | c'' b' | <g' c''>1 \bar "||" \key c \minor c''2 bes'4 bes' | as' g' as'2 \bar "||" \key c \minor g'2 as' | g' f' | es' d' | <g c'>1 } \\ { g'2 bes' bes' as' g' g' s1 g'2 f'4 g' f' d' es'2 es' f' es' d' c' b s1 } >> \bar "||"  }
lower = \absolute { << { es'2 f' g' f' es' d' <c es'>1 \key c \minor es'2 f'4 es' d' b c'2 \key c \minor c' d' bes as g1 <c es>1 } \\ { c2 bes, es f g g, s1 c2 d4 es f g c2 c bes, es f g g, s1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
