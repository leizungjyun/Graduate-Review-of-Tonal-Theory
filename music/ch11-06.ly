\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 207\pt }
global = { \numericTimeSignature \time 4/4 \cadenzaOn }
upper = \absolute { << { g'4 gis' a' \bar "||" e' f' } \\ { e'4 d' c' \bar "||" c' c' } >> \bar "||"  }
lower = \absolute { << { c'4 b a \bar "||" bes a } \\ { c4 e a, \bar "||" c f } >> \bar "||"  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #14 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
