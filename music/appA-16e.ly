\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 529\pt }
global = { \key g \major \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { <g' g''>4 r8 r4 g'8 | e'4( g'8)\sf d'4( g'8)\sf | c'4 r8 r4 d''8 | b'4( d''8)\sf a'4( d''8)\sf }
lower = \absolute { g,16[ b, g b, g b,] g,[ b, f! b, f b,] | g,[ c e c e c] g,[ b, f! b, f b,] | g,[ c e c e c] g,[ a, fis! a, fis a,] | g,[ b, g b, g b,] g,[ c fis! c fis c] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
