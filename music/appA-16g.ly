\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 496\pt }
global = { \key g \major \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { g''4 r8 r e''16([ d'' e'' d'']) | g'4 r8 r e'16([ d' e' d']) | b4 r8 <b g'>4 r8 | <b g'>4 r8 r4\fermata r8 \bar "|."  }
lower = \absolute { g,16[ b, g b, g b,] g,[ c fis c fis c] | g,[ b, g b, g b,] g,[ c fis c fis c] | g,16[ b, d g d b,] g,[ b, d g d b,] | g,4 r8 r4\fermata r8 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
