\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 389\pt }
global = { \omit Staff.TimeSignature\key g \minor }
upper = \absolute { d'2 f' | es' g' | f' e' | cis' d' \bar "||" f'2 g' | f' e' | f'1 \bar "||"  }
lower = \absolute { bes,2 b, | c cis | d g, | a, d \bar "||" d2 bes, | c c | f1 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #10 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
