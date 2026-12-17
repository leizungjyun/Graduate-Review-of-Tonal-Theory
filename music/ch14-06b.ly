\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 394\pt }
global = { \key d \major \time 4/4 }
upper = \absolute { << { fis'4 g' fis' gis' | a' g'! fis'2 \bar "||" fis'4 g' fis' gis' | a' g'! fis'2 } \\ { d'4 e' d' d' | e'2 d' \bar "||" d'4 e' d' d' | e'2 d' } >> \bar "||"  }
lower = \absolute { << { a4 a a b | cis'2 a | a4 a a d' | cis'2 a } \\ { d4 cis d b, | a,2 d | d4 cis d bes, | a,2 d } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
