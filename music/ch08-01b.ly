\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 205\pt }
global = { \key c \minor \time 3/4 }
upper = \absolute { << { es'2 es'4 | es'2 as'4 | as'2 g'4 | g'2. } \\ { c'2 c'4 | c'2 es'4 | f'2 f'4 | es'2. } >> \bar "||"  }
lower = \absolute { << { g2 g4 | as2 c'4 | c'2 b4 | c'2. } \\ { c2 c4 | as,2. | f,2 g,4 | c2. } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
