\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 455\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { \stemUp d''2 c'' | b' c'' | g' g' | d' e' | d' c' | b' c'' | }
lower = \absolute { g2 c | g c | g c | g c | b, c | d c | }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
