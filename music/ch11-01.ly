\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 241\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { << { c''4 c'' d'' d'' | c''1 \bar "||" c''4 cis'' d'' d'' | c''?1 } \\ { e'4 e' f' g' e'1 e'4 e' f' g' e'1 } >> \bar "||"  }
lower = \absolute { << { g4 a a b g1 g4 a a b g1 } \\ { c4 a, d g, c1 c4 a, d g, c1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
