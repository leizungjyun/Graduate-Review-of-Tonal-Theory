\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 425\pt }
global = { \key as \major \time 2/4 \partial 8 }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \tempo "Etwas geschwind" r8 | R2*8 }
 \new PianoStaff <<
 \new Staff { \global as'8(\pp | bes'8.[ des''16 f'8 g']) | as'8.([ c''16 es'8 as']) | bes'8.([ des''16 f'8 g']) |
as'8.([ c''16 es'8) es''-.(]\< | <f' es''>8-.[ <g' es''>-. <as' es''>-. <bes' es''>-.)]\! |
<< { es''4. es''8 } \\ { c''8.([\> bes'16 as'8\!]) as' } >> | << { es''4. es''8 } \\ { bes'8.([\> as'16 g'8 f']\!) } >> | <as' es''>2 }
 \new Staff { \clef bass \global c'8( | des'4 bes8[ es')] | c'4( as8[ c')] | des'4( bes8[ es')] |
c'4( as8)\noBeam \clef treble c'8-.( | des'-.[ es'-. f'-. g'-.]) |
as'8.([ bes'16 as'8]) \clef bass << { c'8 | des'8.[ es'16 des'8 bes] | c'2 } \\ { es8 | es4. es8 | as2 } >> }
 >>
>> }
