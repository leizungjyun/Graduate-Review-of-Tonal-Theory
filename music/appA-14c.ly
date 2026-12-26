\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 116\pt }
global = { \key g \major \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { <b' g''>4 r8 r s8 }
lower = \absolute { g16[ fis g d b, d] g,4 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
