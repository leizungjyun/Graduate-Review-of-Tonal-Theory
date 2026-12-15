\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 136\pt }
global = { \key g \minor \omit Staff.TimeSignature }
upper = \absolute { << { bes'2 c'' | d''1 } \\ { g'2 g' fis'1 } >> \bar "||"  }
lower = \absolute { << { d'2 c' a1 } \\ { g2 es d1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
