\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 229\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { << { g'2 f' | e'1 \bar "||" e'2 f' | e'1 } \\ { e'2 d' c'1 c'2 d' c'1 } >> \bar "||"  }
lower = \absolute { << { g2 g g1 g2 g g1 } \\ { c2 b, c1 c2 b, c1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
