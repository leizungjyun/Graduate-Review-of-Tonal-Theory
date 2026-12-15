\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 349\pt }
global = { \numericTimeSignature \time 4/4 }
upper = \absolute { \stemUp c''4 b' c'' d'' | e'' d'' c''2 \bar "||"
 << { c''4 b' c'' d'' | e'' d'' c''2 } \\ { g'4 g' g' g' | g' g' e'2 } >> \bar "||" }
lower = \absolute { \stemDown c4 g c g, | c g, c2 |
 << { e'4 d' e' b | c' b c'2 } \\ { c4 g c g, | c g, c2 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
