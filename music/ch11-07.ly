\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 142\pt }
global = { \numericTimeSignature \time 4/4 \cadenzaOn }
upper = \absolute { << { g'4 b' a' } \\ { e'4 d' c' } >> \bar "||"  }
lower = \absolute { << { c'4 gis a } \\ { c4 e a, } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
