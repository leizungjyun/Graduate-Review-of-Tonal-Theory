\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 327\pt }
global = { \omit Staff.TimeSignature\key g \minor }
upper = \absolute { bes'4 c'' a' bes' | d''4 e'' d'' cis'' | d''1 \bar "||" bes'4 c'' a' g' | f' e' d'2 \bar "||"  }
lower = \absolute { g4 es f d | bes,4 g, a, a, | d1 \bar "||" g4 es f bes, | a, a, d2 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #10 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
