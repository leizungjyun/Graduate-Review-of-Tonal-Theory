\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 194\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { \stemUp <e' g' c''>2 <d' f' b'> | <c' e' c''>1 \bar "||" <g' c'' e''>2 <f' b' d''> | <e' g' c''>1 \bar "||" }
lower = \absolute { \stemUp c2 g, c1 c2 g, c1 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
