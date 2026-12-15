\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 174\pt }
global = { \numericTimeSignature \time 4/4 }
upper = \absolute { c''1 \bar "||" \stemUp c''4 b' c'' d'' | e'' d'' c''2 \bar "||" }
lower = \absolute { c1 c~ c }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #10 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
