\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 135\pt }
global = { \key g \major \omit Staff.TimeSignature }
upper = \absolute { << { b'2 a' | fis' g' } \\ { g'2 e' d' d' } >> \bar "||"  }
lower = \absolute { << { d'2 c' a b } \\ { g,2 a, d g, } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
