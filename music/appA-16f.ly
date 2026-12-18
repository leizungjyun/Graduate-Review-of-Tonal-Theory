\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 525\pt }
global = { \key g \major \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { g'4 r8 r a''16([ g'' a'' g'']) | e''8-.[ a''16( g'' a'' g'']) d''8-.[ a''16( g'' a'' g'']) | c''4 r8 r e'''16([ d''' e''' d''']) | b''8-.[ e'''16( d''' e''' d''']) a''8-.[ e'''16( d''' e''' d''']) }
lower = \absolute { g,16[ b, g b, g b,] g,[ b, f! b, f b,] | g,[ c e c e c] g,[ b, f! b, f b,] | g,[ c e c e c] g,[ a, fis! a, fis a,] | g,[ b, g b, g b,] g,[ c fis c fis c] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
