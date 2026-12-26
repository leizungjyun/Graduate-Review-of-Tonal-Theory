\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 570\pt }
global = { \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { e''!16([ b'8.~]\> b'2)\! | c''16([ gis'8.~]\> gis'4..)\! b'16( | b'16[ b' c'' b'] \tuplet 3/2 { a'8[ b' c''] } \tuplet 3/2 { e''8.[ d''16 a'8]) } | \acciaccatura a'8 c''2 \tuplet 3/2 { b'8([ c'' cis'']) } | \tuplet 15/12 { d''16([ e'' d'' cis'' d'' dis'' e'' f'' fis'' g'' gis'' b'' a'' g''! f''!]) } }
lower = \absolute { <e! gis d'>4 <e gis d'>4 <e gis d'>4  | <e a d'>4 <e b d'> <e b d'> | a,4 <a d' f'> <a d' f'> | <a c' f'>4 <a c' f'> <as c' f'> | <g c' f'>4 <g b f'> <g b f'> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
