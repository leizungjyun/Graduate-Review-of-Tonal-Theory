\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 350\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { << { c''2 b' | c''1 \bar "||" e''4 c'' b'2 | c''1 \bar "||" e''4 c'' b'2 | c''1 } \\ { g'2 g' g'1 g'4 g' g'2 g'1 g'4 g' g'2 g'1 } >> \bar "||"  }
lower = \absolute { << { e'2 d' e'1 c'4 e' d'2 e'1 c'4 c' d'2 e'1 } \\ { c2 g c1 c4 c g2 c1 c4 e g2 c1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
