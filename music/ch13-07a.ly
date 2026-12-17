\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 452\pt }
global = { \key f \major \time 4/4 }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \autoBeamOff R1*4 | c'4 c'8 c' f'4. f'8 }
 \addlyrics { Wie klag’ ich’s aus, das }
 \addlyrics { \override LyricText.font-shape = #'italic How can I lament, the }
 \new PianoStaff <<
 \new Staff { \global \stemDown <c'' f''>4\pp <c'' f''>8-.( [ <c'' f''>-.) ] <c''~ e''>4( c''8) r8 |
\stemUp <c' a'>4 <c' g'>8-.( [ <c' f'>-.) ] <c' e'>4( c'8) r |
< c' es'>4 <bes d'>8[ bes] <a! c'>4 <bes c'> | <a c'>1\fermata |
<as c'>4\pp <as c'>8[\< <bes c'>] <as c' f'>4\> <c' f'>\! }
 \new Staff { \clef bass \global \clef treble <f' as'>4 <f' as'>8[ <f' as'>] <c' g'>4~ <c' g'>8 r |
\clef bass <f b>4 <f b>8[ <f b>] <c g>4~ <c g>8 r |
<a, fis>4 <b, f!>8[ <d f>] <c f>4 <c e> | <f, c f>1\fermata |
<f, c>4 <f, c>8[ <g, c e>] << { f4 f } \\ { <as, c>4 as, } >> }
 >>
>> }
