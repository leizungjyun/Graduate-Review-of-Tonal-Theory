\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 422\pt }
global = { \key e \major \time 3/4  }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \autoBeamOff R2.*4 | r4 r8 e'8 fis'8. gis'16 }
 \addlyrics { Es ist schon }
 \addlyrics { \override LyricText.font-shape = #'italic It is late, }
 \new PianoStaff <<
 \new Staff { \global r4\mf <gis e'>8([ <b fis'> <e' gis'>) <fis' a'>] | <e' gis'>4( <dis' fis'>8[ <a cis'>\< <dis' fis'>8.) <a' cis''>16] | <a' cis''>4\> <gis' b'>8([ <e' gis'> <gis e'>) <e' gis'>] | <e' gis'>4(\! <dis' fis'>8[ <a cis'> <dis' fis'>8.) <a cis'>16] | <a cis'>4 <gis b>8([ <gis e'> <b fis'>) <e' gis'>] }
 \new Staff { \clef bass \global << { r4 b,2~ | b,4 b,2~ | b,4 b,2~ | b,4 b,2~ | b,4 b,2 } \\ { e,2. b,, e, b,, e, } >> }
 >>
>> }
