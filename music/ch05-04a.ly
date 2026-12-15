\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 105\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { c''2 c'' } \\ { e'2 e' } >> \bar "||"  }
lower = \absolute { << { g1 } \\ { c4 b, c2 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #10 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
