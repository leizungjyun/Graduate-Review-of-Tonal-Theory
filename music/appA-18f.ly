\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 565\pt }
global = { \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { f''!4( d''!2) | e''!16([ b'8.~]\> b'2)\! | c''16([ gis'8.~]\> gis'4..)\! b'16( | \tuplet 6/4 { b'16[ b' b' b' c'' b'] } \tuplet 3/2 { a'8[ b' c''] } \tuplet 3/2 { e''[ d'' a']) } | \acciaccatura a'8 c''2( b'8[ c'']) }
lower = \absolute { <f! a! es'>4 <f a d'!> <f a d'> | <e! gis d'>4 <e gis d'>4 <e gis d'>4  | <e a d'>4 <e b d'> <e b d'> | a,4 <a d' f'> <a d' f'> | <a c' f'>4 <a c' f'> <as c' f'> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
