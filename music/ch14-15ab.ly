\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 435\pt }
global = { \time 4/4 }
upper = \absolute { << { c''4 a' bes'2 | a'4 gis' a'2 | c''4 c'' bes' bes' | a' gis' a'2 } \\ { a'4 e' f'2 | e'1 | a'4 a' f' f' | e' e' e'2 } >> \bar "||"  }
lower = \absolute { << { e'4 e' d'2 | c'4 b c'2 | e'4 f' d' d' | c' b c'2 } \\ { a,4 c bes, d | e e, a,2 | a4 f bes d | e2 a } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #16 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
