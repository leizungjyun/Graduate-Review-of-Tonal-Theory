\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 101\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { e'4 f' g' } \\ { c'4 b c' } >> \bar "||"  }
lower = \absolute { << { g4 g g } \\ { c4 d e } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
