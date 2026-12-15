\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 405\pt }
global = { \key g \minor \omit Staff.TimeSignature }
upper = \absolute { << { bes'2 g' | a' fis' | g' a' | bes'1 | a' | fis' | g' } \\ { g'2 g' es' d' d' c' d'2 g' es'1 d' d' } >> \bar "||"  }
lower = \absolute { << { d'2 d' c' a g fis g bes c'1 c' bes } \\ { g,2 bes, c~ c bes, a, g,1 c d, g, } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
