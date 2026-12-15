\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 457\pt }
global = { \omit Staff.TimeSignature \time 3/4 \set Score.currentBarNumber = #5 }
upper = \absolute { \tuplet 3/2 4 { e'8[ a' c''] e''[ a'' c'''] e'''[ c''' a'']  |
 \parenthesize e'''[ c''' f''] d'''[ b'' f''] d'''[ b'' f''] |
 d'''[ b'' e''] c'''[ a'' e''] b''[ gis'' d''] } | <c'' a''>4 r }
lower = \absolute { <c c'>2. | <d d'> | <e e'>4 r <e, e> | a, a }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
