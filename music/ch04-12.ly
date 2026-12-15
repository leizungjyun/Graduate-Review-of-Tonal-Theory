\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 358\pt }
global = { \numericTimeSignature \time 4/4 }
upper = \absolute { << { e''4 d'' c''2 | b'4 c'' d''2 | c''4 b'8[ c''] b'4 c'' | d''1 } \\ { g'4 g' e'2 | g'4 g'8[ a'] b'2 | g'4 g' g' g' | g'1 } >> \bar "||" }
lower = \absolute { << { c'4 b c'2 | d'4 e' d'2 | e'4 d'8[ e'] d'4 e' | b1 } \\ { c4 g c2 | g4 c g2 | c4 g8[ c] g4 c | g,1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
