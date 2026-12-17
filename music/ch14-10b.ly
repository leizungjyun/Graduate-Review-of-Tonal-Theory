\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 456\pt }
global = { \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { g'8[ e'' g' g'' f'' e''] | e''4 d''8[ f''' e''' d'''] | c'''4. g''8[ a'' b''] \bar ":|.:" <c'' e'' g'' c'''>4\ff <c'' e'' g'' c'''>8[ <c'' e'' g'' c'''>] <c'' e'' g'' c'''>4 | <c'' es'' as'' c'''>4 <c'' es'' as'' c'''>8[ <c'' es'' as'' c'''>] <c'' es'' as'' c'''>4 |
<es'' g'' bes'' es'''>4 <es'' g'' bes'' es'''>8[ <es'' g'' bes'' es'''>] <es'' g'' bes'' es'''>4 }
lower = \absolute { c4 <g c' e'> <g c' e'> | g, <g b f'> <g b f'> | c <g c' e'> r | <c, c>4 <c g bes>8[ <c g bes>] <c g bes>4 | <as,, as,> <es as c'>8[ <es as c'>] <es as c'>4 |
<es, es> <es bes des'>8[ <es bes des'>] <es bes des'>4 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
