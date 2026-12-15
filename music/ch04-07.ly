\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 292\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { f''4 e'' \bar "||" b' c'' \bar "||" f' e' \bar "||" } \\ { b'4 c'' f' e' b g } >> }
lower = \absolute { << { d'4 c' g g d c } \\ { g4 c g c g, c } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
