\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 126\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { b'2 c'' } \\ { d'2 e' } >> }
lower = \absolute { g2 c }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
