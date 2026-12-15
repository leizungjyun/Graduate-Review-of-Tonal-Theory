\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 131\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { g'4 f' e' } \\ { e'4 d' c' } >> \bar "||" }
lower = \absolute { << { c'4 b c' } \\ { c4 g, c } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
