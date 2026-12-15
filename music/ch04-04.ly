\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 252\pt }
global = { \omit Staff.TimeSignature \time 8/4 }
upper = \absolute { R1*2 \bar "||" R1*2 \bar "||" <g d''>1 <d' c''> \bar "||" <c' g''> <a' g''> \bar "||" }
lower = \absolute { <d, c'>1 <e, g> \bar "||" <c g'> <a f'> \bar "||" R1*2 \bar "||" R1*2 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
