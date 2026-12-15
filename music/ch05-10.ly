\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 104\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { e'4 f' g'2 } \\ { c'4 c' c'2 } >> \bar "||"  }
lower = \absolute { << { g4 a g2 } \\ { c4 a, e,2 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #14 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
