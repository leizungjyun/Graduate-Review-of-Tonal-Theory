\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 193\pt }
global = { \key des \major \numericTimeSignature \partial 4 }
upper = \absolute { des'4 | << { des'2 es' | f'1\fermata } \\ { bes2 c' | des'1\fermata } >> \bar "||"  }
lower = \absolute { r4 | << { f2 as | as1\fermata } \\ { bes,2 as, | des,1\fermata } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
