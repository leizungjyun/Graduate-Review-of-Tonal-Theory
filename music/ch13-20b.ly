\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 452\pt }
global = { \key e \major \time 3/4 \omit Staff.TimeSignature  }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \autoBeamOff gis'4( fis') r | r r8 gis' e'8. gis'16 | gis'4( fis') r8 fis' | gis'2 gis'4 | ais'4.^\< ais'8 bis' cisis''\! }
 \addlyrics { spät, es ist schon kalt, was reit’st du ein -- sam durch den }
 \addlyrics { \override LyricText.font-shape = #'italic \skip 1 it is cold \skip 1 why "do you" ride alone through the }
 \new PianoStaff <<
 \new Staff { \global <e' gis'>4( <dis' fis'>8[ <a cis'> <dis' fis'>8.) <a' cis''>16]\< | <a' cis''>4 <gis' b'>8\!([ <e' gis'> <gis e'>) <e' gis'>] | <e' gis'>4( <dis' fis'>8[ <a cis'> <dis' fis'>) <a cis'>] | r8 <gis e' gis'>[ <gis e' gis'> <gis e' gis'>\< <gis e' gis'> <gis e' gis'>] | r <cisis' eis' gis' ais'>[ <cisis' eis' gis' ais'> <cisis' eis' gis' ais'>] r <cisis' eis' gis' ais'>\! }
 \new Staff { \clef bass \global << { b,4 b,2~ | b,4 b,2~ | b,4 b,2~ | b,2. } \\ { b,,2. e, b,, e, } >> | <ais,, ais,>2. }
 >>
>> }
