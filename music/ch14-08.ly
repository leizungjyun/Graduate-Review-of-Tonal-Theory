\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 300\pt }
global = { \key c \minor \time 4/4 }
upper = \absolute { << { c''4 c'' b'2 | c''1 \bar "||" c''4 c'' c'' b' | c''1 } \\ { es'4 es' d'2 | es'1 \bar "||" es'4 es' es' d' | es'1 } >> \bar "||"  }
lower = \absolute { << { g4 fis g2 | g1 | g4 fis g2 | g1 } \\ { c4 as, g,2 | c1 | c4 as, g,2 | c1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
