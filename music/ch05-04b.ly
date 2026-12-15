\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 105\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { c''4 d'' c''2 } \\ { e'4 d' e'2 } >> \bar "||"  }
lower = \absolute { << { g4 g g2 } \\ { c4 b, c2 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
