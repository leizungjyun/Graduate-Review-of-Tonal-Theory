\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 323\pt }
global = { \omit Staff.TimeSignature\key g \minor }
upper = \absolute { bes'2 c''4 c'' | bes'4 c'' a' bes' | g'4 a' g' fis' | g'1 \bar "||"  }
lower = \absolute { g2~ g4 fis | g4 es f d | es4 c d d, | g,1 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #10 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
