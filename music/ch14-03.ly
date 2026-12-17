\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 445\pt }
global = { \key c \minor \time 4/4 }
upper = \absolute { << { es''4 des'' c'' b' | c''1 \bar "||" es''4 des'' c'' b' | c''1 \bar "||" es''2 des'' | c'' c''4 b' | c''1 } \\ { c''4 as' g' g' | g'1 \bar "||" c''4 as' a' g' | g'1 \bar "||" c''2 as' | a' g'4 g' | g'1 } >> \bar "||"  }
lower = \absolute { << { g'4 f' es' d' | es'1 | g'4 f' es' d' | es'1 | g'2 f' | es' es'4 d' | es'1 } \\ { c4 f g g, | c1 | c4 f fis g | c1 | c2 f | fis g4 g, | c1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
