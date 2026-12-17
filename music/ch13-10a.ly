\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 140\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { a'2 as' g'1 } \\ { f'1 e'1 } >> \bar "||"  }
lower = \absolute { << { c'1 c' } \\ { f1 c } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
