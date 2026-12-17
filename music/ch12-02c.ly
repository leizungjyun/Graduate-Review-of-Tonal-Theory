\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 468\pt }
global = { \key d \major \time 2/2 \omit Staff.TimeSignature\partial 2 }
upper = \absolute { \bar ".|:" a''8([\p gis'' a'' gis'']) | a''([ b'' gis'' e'']) g''!([ a'' fis'' d'']) |
d'''([\f cis''' b'' ais'']) b''([ a''! g'' fis'']) |
<< { g''4(\p fis'') e'' d'' | fis''2( e''8) r8 r4 } \\ { e''4 d'' s gis' a'2. } >> }
lower = \absolute { r2 | <b dis'>4( <e e'>) <a cis'>( <d d'!>) | \clef treble b'8([ a' g' fis']) g'([ fis' e' d']) |
<< { a'2~ a'4 r4 | d'2( cis'8) r r4 } \\ { cis'4 d' cis' b a2. } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
