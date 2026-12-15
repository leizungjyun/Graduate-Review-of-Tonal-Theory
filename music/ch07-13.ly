\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 355\pt }
global = { \key g \major \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { g'2 g' fis' g' s b' a' fis' g' \bar "||" g'~ g' fis' g' } \\ { d'2 e' d' d' s g' g'~ g' d' d' c'~ c' b } >> \bar "||"  }
lower = \absolute { << { b2 a a b s d' e' d'4 c' b2 b a a g } \\ { g,2 c d g s g c d g g, a, d g, } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
