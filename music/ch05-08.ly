\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 245\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { << { e''4 d'' c''2 \bar "||" c''4 b' c''2 \bar "||" e''4 f'' g''2 } \\ { g'4 f' g'2 g'4 f' g'2 c''4 b' c''2 } >> \bar "||"  }
lower = \absolute { << { c'4 b c'2 e'4 d' c'2 g'4 f' e'2 } \\ { c4 d e2 c4 d e2 c4 d e2 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
