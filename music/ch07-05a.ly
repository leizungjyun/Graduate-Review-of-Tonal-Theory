\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 470\pt }
global = { \key d \minor \time 2/2 }
upper = \absolute { \tempo "Largo" r2 cis'4( d') | a'2.\fermata \tempo "Allegro" a'8([\p g']) |
 g'([ f']) f'([ e']) e'([ d']) a'([ g']) | g'([ f']) f'([ e']) e'([ d']) d''([_\markup\italic "cresc." c''!]) |
 c''([ bes']) bes'([ a']) a'([ g']) g'([ gis']) |
 << { gis'4.(\sf\> \turn b'16[ a'] a'2)\!\p\fermata } \\ { f'2 e' } >> }
lower = \absolute { <cis,~ e,~ a,~ cis e a>1\arpeggio\pp\sustainOn | <cis, e, a,>2.\fermata <cis a>4-! |
 <d a>-! <e a>-! <f a>-! <cis a>-! | <d a>-! <e a>-! <f a>-! <fis d'>-! |
 <g d'>-! <a d'>-! <bes d'>-! <bes d'>-! | <a d'>2 <a cis'>_\fermata }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
