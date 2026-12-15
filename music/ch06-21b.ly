\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 274\pt }
global = { \key g \major \time 4/4 }
upper = \absolute { << { b'2 a'~ | a'4 g' g'2~ | g'4 fis' g'2 | a' b' } \\ { g'2~ g'4 fis' d'2 e' d' d' d' d' } >> \bar "||"  }
lower = \absolute { << { d'2 c' d'~ d'4 c' a2 g a~ a4 g } \\ { g,2 a, b, c d4. c8~ c4 b, fis,2 g, } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
