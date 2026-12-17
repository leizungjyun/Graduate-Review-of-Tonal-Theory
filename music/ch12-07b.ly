\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 324\pt }
global = { \omit Staff.TimeSignature\key g \minor }
upper = \absolute { bes'4 c'' bes' a' | bes'1 \bar "||" bes'4 c'' a' bes' | bes'4 a' bes'2 \bar "||"  }
lower = \absolute { g4 es f f, | bes,1 \bar "||" g4 es f d | es4 f bes,2 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #10 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
