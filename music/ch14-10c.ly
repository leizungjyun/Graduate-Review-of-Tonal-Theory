\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 458\pt }
global = { \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { <es'' as'' c'''>4. b'!8[\p c'' d''!] | c''[ c''' b'' c''' d''' es'''] |
g''4 \ottava #1 a'''!8[ g''' f''' e'''!] | e'''4 d'''8[ f'''' e'''' d''''] |
c''''4. \ottava #0 g''8[ a'' b''] \bar ":|." \ottava #1 c''''2 \ottava #0 }
lower = \absolute { <as c'>2 r4 | as,4 <as c' fis'> <as c' fis'> |
g, <g c' e'! g'> <g c' e' g'> | g, <g b f'> <g b f'> | c <g c' e'> r | c <g c' e'> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #16 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
