\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 198\pt }
global = { \omit Staff.TimeSignature\key g \minor }
upper = \absolute { bes'4 c'' a' bes' | g'4 f' es' d' | es'1 \bar "||"  }
lower = \absolute { g4 es f d | es4 as, bes, bes, | es1 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #10 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
