\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 515\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { bes'16([ a' d'' c'']) c''4 r \acciaccatura d'''8 c'''8([ bes''16 a'']) | g''4.( e''!8) f''16([ c''' b''! c'''] \acciaccatura d'''8 c'''8[ bes''!16 a'']) | g''8 g''4( e''!8) f''16([ c''' b''! c'''] \acciaccatura d'''8 c'''8[ bes''!16 a'']) }
lower = \absolute { r8 f([ a c']) a([ f a c']) | bes8([ c' bes c'] a[ c' a c']) | bes8([ c' bes c'] a[ c' a c']) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
