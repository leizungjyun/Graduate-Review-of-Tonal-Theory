\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 419\pt }
global = { \time 3/4 \partial 4 }
upper = \absolute { g''4\ff \bar ".|:" <c'' e'' g'' c'''>4\fz <c'' e'' g'' c'''>8[ <c'' e'' g'' c'''>] <c'' e'' g'' c'''>4 | <c'' f'' a''>4 <c'' f'' a''> <c'' f'' a''> |
<d'' fis'' a'' d'''>4\fz <d'' fis'' a'' d'''>8[ <d'' fis'' a'' d'''>] <d'' fis'' a'' d'''>4 |
<d'' g'' b''!>4. fis'8[\p g' a'] | g'[ a'' g'' f''! e'' d''] }
lower = \absolute { r4 | <c, c>4 <c g bes>8[ <c g bes>] <c g bes>4 | <f, f>4 <a, a> <f, f> |
<d, d> <d a c'>8[ <d a c'>] <d a c'>4 | <g b!>2 r4 | g, <g b f'!> <g b f'> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
