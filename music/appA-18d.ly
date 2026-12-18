\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 557\pt }
global = { \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { e''2.-> | r4 \acciaccatura fis''8 dis''2\p | \tuplet 6/4 { e''!16([ f''! as'' g'' fis'' f''!]) } d''!2 | \acciaccatura gis''8 c'''8[ r16 b''16(^\mordent] gis''8) r gis'4( | a'2.) }
lower = \absolute { <g b e'>4 <g b e'>4 <g b e'>4  | <fis ais e'>4 <fis ais dis'> <fis ais dis'> | <f! a! es'>4 <f a d'!> <f a d'> | <e, e>4 <e b d'> <e b d'> | a,4( <e c'>) <a c' e'> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
