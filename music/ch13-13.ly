\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 396\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { << { e'2 e' | f' f' | e'1 \bar "||" e'2 e' | f' f' | e'1 } \\ { c'2 cis' | c'! b | c'1 \bar "||" c'2 cis' | d' d' | c'1 } >> \bar "||"  }
lower = \absolute { << { g2 a | a g | g1 | g2 a | a b | g1 } \\ { c2 a, | f, g, | c1 | c2 a, | d g, | c1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
