\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 449\pt }
global = { \key e \major \time 3/4 \omit Staff.TimeSignature  }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \autoBeamOff r4 r8 e'^\f fis'8. gis'16 | gis'4( fis') r8 cis'' | cis''4.( b'8[ e']) gis' | gis'4( fis') << { fis'4 } \\ { b4 } >> | e'4. e'8 fis'8. gis'16 | gis'8. fis'16 fis'4 r8 cis'' }
 \addlyrics { So reich ge -- schmückt ist Ross und Weib, so wun -- der -- schön, so wun -- der -- schön der }
 \addlyrics { \override LyricText.font-shape = #'italic So richly \skip 1 covered are horse and woman, so \skip 1 \skip 1 beautiful \skip 1 her }
 \new PianoStaff <<
 \new Staff { \global <gis e' gis'>4\laissezVibrer <gis e'>8([ <gis e'> <b fis'>8. <e' gis'>16)] | <e' gis'>4( <dis' fis'>8[ <a cis'> <dis' fis'>8.) <a' cis''>16] | <a' cis''>4 <gis' b'>8([ <e' gis'> <gis e'>) <e' gis'>] | <e' gis'>4( <dis' fis'>8[ <a cis'> <dis' fis'>) <a cis'>] | <a cis'>4 <gis b>8([ <gis e'> <b fis'>8. <e' gis'>16)] | <e' gis'>4( <dis' fis'>8[ <a cis'> <dis' fis'> <a' cis''>)] }
 \new Staff { \clef bass \global << { s4 b,2~ | b,4 b,2~ | b,4 b,2~ | b,4 b,2~ | b,4 b,2~ | b,4 b,2 } \\ { e,2. b,, e, b,, e, b,, } >> }
 >>
>> }
