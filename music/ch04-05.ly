\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 419\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { << { g'1 | g'2 e' \bar "||" g'1 | g'4 f' e'2 \bar "||" g'1 | f'2 e' \bar "||" e'1 | f'2 e' \bar "||" c'1 | f'2 e' \bar "||" } \\ { e'1 d'2 c' e'1 d'2 c' e'1 d'2 c' c'1 d'2 c' c'1 b2 c' } >> }
lower = \absolute { << { c'1 b2 g c'1 b2 g c'1 b2 g g1 b2 g e1 g2 g } \\ { c1 g,2 c c1 g,2 c c1 g,2 c c1 g,2 c c1 g,2 c } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
