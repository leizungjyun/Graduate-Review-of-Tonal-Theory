\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 540\pt }
global = { \time 4/4 }
upper = \absolute { <e'' bes'' e'''>2^( \sf <f'' a'' f'''>8)\p r r4 | <b'! f'' b''!>2^(\sf <c'' e'' c'''>8)\p r r4 | \ottava #1 <fis'' c''' fis'''>2 <fis'' c''' fis'''>4(-._\markup \italic "cresc." <fis'' c''' fis'''>-.) | <g'' b'' g'''>4.(\f \ottava #0 gis''8\p a''[ f''! d'' c''] | b'8.) ([ d''32 c''] b'4)~ b'16[ c'' d'' e''] f''[ d'' c'' b'] }
lower = \absolute { <c g c'>2(\arpeggio\sustainOn <f, c f>8) r\sustainOff r4 | <g, d g>2_(\sustainOn <a, c a>8) r\sustainOff r4 | \acciaccatura d,8 <d a d'>2\sustainOn <d a d'>4(-. <d a d'>-.)\sustainOff | <g, d g>4\sustainOn r\sustainOff r2 | <g, g>8\sustainOn <g b g'>8[ <g b g'>\sustainOff <g b g'>] <f g d'>[ <f g d'> <f g b> <f g b>] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
