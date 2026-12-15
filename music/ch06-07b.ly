\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 470\pt }
global = { \key des \major \omit Staff.TimeSignature \time 3/4 \set Score.currentBarNumber = #61 }
upper = \absolute { 
 <c' es'>4(\p <c' f'>) s4 | bes'8.[ as'16] f'2 |
 <c' es'>4(\p <c' f'>) s4 | s2 }
lower = \absolute { 
 <as,, as, ges>4 <as,, as, ges> << { \tuplet 5/4 { g16[ as c ges c'] } } \\ { r4 } >> |
 << { e8.[ f16] as2 } \\ { des,4 s2 } >> |
 <as,, as, ges>4 <as,, as, ges> << { \tuplet 5/4 { g16[ as c ges c'] } } \\ { r4 } >> |
 << { <beses ges'>8.[ <as f'>16] des'4 } \\ { des,8.[( as,16] <des, des f>4) } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #14 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
