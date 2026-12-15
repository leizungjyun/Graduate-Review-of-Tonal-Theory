\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 92\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { g'4 f' e' } \\ { c'4 b c' } >> \bar "||"  }
lower = \absolute { << { g4 g g } \\ { e4 d c } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
