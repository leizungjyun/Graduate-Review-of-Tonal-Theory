\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 454\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { << { e''2 c'' | b' c'' \bar "||" g' c'' \bar "||" e' g' \bar "||" b' g' | g'1 \bar "||" d''2 g'' \bar "||" c''2 e'' } \\ { g'2 g' g' g' e' g' c' c' d' d' e'1 g'2 g' d' d' } >> \bar "||"  }
lower = \absolute { << { c'2 c' d' e' c' c' g g g g g1 b2 d' g g } \\ { c2 e g c c e c e g, b, c1 g,2 b, g, b, } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
