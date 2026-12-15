\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 159\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { << { e''4 d'' c''2 \bar "||" e''4 d'' c''2 } \\ { c''4 b' c''2 c''4 b' c''2 } >> \bar "||"  }
lower = \absolute { << { g'2 g' g' g' } \\ { c4 f e2 c4 g8[ f] e2 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #14 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
