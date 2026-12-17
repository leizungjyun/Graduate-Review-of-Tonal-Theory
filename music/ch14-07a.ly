\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 313\pt }
global = { \key g \minor \numericTimeSignature \time 4/4 }
upper = \absolute { << { d''2 cis'' | d''1 \bar "||" d''2 cis'' | d''1 \bar "||" d''2 cis'' | d''1 } \\ { bes'2 g' | a'1 \bar "||" bes'2 bes' | bes' a' \bar "||" bes'2 a' | a'1 } >> \bar "||"  }
lower = \absolute { << { g'2~ g' | fis'1 | g'2~ g' | g' fis' | g'~ g' | fis'1 } \\ { g2 es | d1 | g2 es | d1 | g2 es | d1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
