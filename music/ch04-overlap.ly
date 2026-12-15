\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 142\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { a'4 d'' gis' a' } \\ { e'4 a' e' c' } >> }
lower = \absolute { << { c'4 f' e' e' } \\ { a4 d e a, } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
