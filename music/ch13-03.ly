\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 405\pt }
global = { \time 4/4 }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \tempo "Nicht zu schnell" \autoBeamOff r2 r8 e'8^\mf d'8. c'16 | f'2 r8 f' f' f' | as'2.~ as'8 g' | e'2 }
 \addlyrics { Ich grol -- le nicht, und wenn das Herz __ auch bricht, }
 \addlyrics { \override LyricText.font-shape = #'italic I bear no grudge and when the heart \skip 1 breaks, }
 \new PianoStaff <<
 \new Staff { \global <g c' e'>8->\mf <g c' e'> <g c' e'> <g c' e'> <g c' e'>8-> <g c' e'> <g c' e'> <g c' e'> | <f c' f'>8-> <f c' f'> <f c' f'> <f c' f'> <a c' f'>8-> <a c' f'> <a c' f'> <a c' f'> | <as c' f'>8-> <as c' f'> <as c' f'> <as c' f'> <g b d' f'>8-> <g b d' f'> <g b d' f'> <g b d' f'> | <g c' e'>8-> <g c' e'> <g c' e'> <g c' e'>  }
 \new Staff { \clef bass \global r2 <c, c>2 | <a,, a,> <f,, f,> | <d,, d,> <g,, g,> | <c, c> }
 >>
>> }
