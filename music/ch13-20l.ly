\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 453\pt }
global = { \key e \major \omit Staff.TimeSignature \time 3/4  }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\layout { \context { \Staff \remove "Time_signature_engraver" } }
\score { <<
 \new Staff { \global \autoBeamOff e'2. | R2.*8 \bar "|."  }
 \addlyrics { Wald. }
 \new PianoStaff <<
 \new Staff { \global <gis e'>4\fp <gis e'>8([ <b fis'> <e' gis'> <fis' a'>)] | <e' gis'>4( <dis' fis'>8[ <a cis'> <dis' fis'>8.) <a' cis''>16] | <a' cis''>4 <gis' b'>8([ <e' gis'> <gis e'>) <e' gis'>] | <e' gis'>4( <dis' fis'>8[ <a cis'> <dis' fis'>8.) <a cis'>16] | <a cis'>4 <gis b>8([ <gis e'> <b fis'> <e' gis'>)] | <e' gis'>4( <dis' fis'>8[ <a cis'> <dis' fis'>8.) <a' cis''>16] | <a' cis''>4^\markup \italic "ritard." <gis' b'>8[ <e' gis'> <gis e'> <b fis'>] | <e' gis'>2.~ | <e' gis'>2.\fermata }
 \new Staff { \clef bass \global << { e,2 b,4~ | b,2 b,4~ | b,2 b,4~ | b,2 b,4~ | b,2 b,4~ | b,2 b,4~ | b,2 cis'4~ | cis'4 b2 | s2. } \\ { \grace e,,8( e,,2.) | b,, | e, | b,, | e, | b,, | e, | s4 b8[ gis e fis] | <e gis b>2.^\fermata } >> }
 >>
>> }
