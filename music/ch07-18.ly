\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 245\pt }
global = { \key g \major \time 3/4 \partial 4 }
upper = \absolute { << { d''4 | c'' b' a' | fis'2. | g' } \\ { b'4 a' g' e' d'2. d' } >> \bar "||"  }
lower = \absolute { << { g'4 e' d' c' c'2. b } \\ { g,4 a, b, c d2. g, } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #14 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
