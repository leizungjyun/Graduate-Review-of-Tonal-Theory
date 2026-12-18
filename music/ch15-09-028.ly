\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 517\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { \acciaccatura d''8 c''4.( bes'16[ a']) g'8([ f' g' a']) | c''8( bes'4 g'8) bes'8( a'4 f'8) | e'!16([ f' g' a'] b'![ c'' b' c'']) c'4 r | <a' c''>4. d''16([ c'']) bes'!8-![ a'-! g'-! f'-!] }
lower = \absolute { \grace { s8 } r8 a,([ c f]) a4 r | g4( e!) f( d) | c4 r c16([ d bes,! c] a,[ bes, g, a,]) | f,4 f r2 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
