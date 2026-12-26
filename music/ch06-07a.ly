\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 439\pt }
global = { \key des \major \time 3/4 \set Score.currentBarNumber = #57 }
upper = \absolute {
 <des' f'>4^(\f <c' ges'>) s4 | bes'8.[ beses'16] as'2 |
 <des' as'>4^(\f <des' bes'>) s4 | es''8.[ des''16] bes'4 ges'8.[ f'16] }
lower = \absolute {
 <des, as, des f as>4 <es, as, es ges> << { \tuplet 5/4 { g16[^\p as c ges c'] } } \\ { r4 } >> |
 R2. | <f, des f as>4 <ges, des ges bes> << { \tuplet 5/4 { \once \override Beam.positions = #'(6 . 6.6) ges16[^\p a bes \change Staff = "up" \stemDown des' ges'] \change Staff = "down" } } \\ { r4 } >> | R2. }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #14 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
