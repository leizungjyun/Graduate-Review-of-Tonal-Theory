\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 388\pt }
global = { \key g \major \omit Staff.TimeSignature \time 3/4 \set Score.currentBarNumber = #31 }
upper = \absolute { r8 d''-.\p[ cis''-. d''-.] <e'' g''>([\f <d'' fis''>]) |
 r8\p d''-.[ cis''-. d''-.] <g'' b''>([\f <fis'' a''>]) |
 r8\p d''-.[ cis''-. d''-.\f] <b'' d'''>([ <a'' cis'''>]) |
 <a'' c'''!>8([ <g'' b''>]) <f'' gis''>16([ <es'' a''>) <e''! fis''>16( <d'' g''!>]) }
lower = \absolute { d4 r4 cis'8([ d']) | d4 r4 cis'8([ d']) | d4 r4 \clef treble gis'8([ a']) |
 fis'8([ g']) d'16([ cis') c'16( b]) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
