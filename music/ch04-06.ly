\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 190\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { g'4 f' e' d' c' } \\ { e'4 d' c' b g } >> \bar "||" }
lower = \absolute { << { c'4 b g f e } \\ { c4 g, c g, c } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #19 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
