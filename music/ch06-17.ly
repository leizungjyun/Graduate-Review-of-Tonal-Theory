\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 338\pt }
global = { \omit Staff.TimeSignature \time 3/4 }
upper = \absolute { << { g'4 g' e' \bar "||" g'8[ as'] g'[ f'] e'4 \bar "||" g'4 as'8[ g'] f'[ e'] } \\ { e'4 d' c' e' d' c' e' d' c' } >> \bar "||"  }
lower = \absolute { << { g4 g g g g g g g g } \\ { c4 b, c c b, c c b, c } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
