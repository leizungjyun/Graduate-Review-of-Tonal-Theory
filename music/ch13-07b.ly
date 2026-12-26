\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 466\pt }
global = { \key f \major \omit Staff.TimeSignature }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \autoBeamOff as'8([ g']) as' bes' as'2 | as'4. as'8 b'4 bes' | bes'8 c'' des''8\( [ \grace { es''16([ des'']) } c''16.]\) bes'32 c''2 | c''4 g'8 a' bes'4. }
 \addlyrics { Ster -- be -- ge -- fühl, das auf -- lö -- send durch die Glie -- der rinnt? wie sing’ ich’s aus, }
 \addlyrics { \override LyricText.font-shape = #'italic feeling of death \skip 1 that flows, \skip 1 dissolving \skip 1 through my limbs \skip 1 How shall I express, }
 \new PianoStaff <<
 \new Staff { \global << { as'8[ g'] <c' f' as'>[ <c' e' bes'>] <c' f' as'>4 <c' as'>8[ <f' as'>] | <es' as'>4 <es' as'>8[ <es' as'>] b'4 bes' | bes'8[ c''] des''[ c''16. bes'32] c''4 c''8[ c''] | c''4 g'8[ a'] bes'2 } \\ { <des' f'>4 s2. | s2 <e' as'>2 | <es' as'>4 <es' g'> <es' as'>2 | c'4 c'8[ c'] c'4 s4 } >> }
 \new Staff { \clef bass \global << { as8[ g as bes] as4 as8[ as] | as4 as8[ as] b4( bes) | bes8[ c'] des'[ c'16. bes32] c'4 c'8[ c'] | a4 e!8[ f] g2 } \\ { <bes, des>4 c8[ c] f4 es8[ des] | c4 c8[ c] <des e! as>2 | <es as>4 <es g> as2 | c2 c4 s } >> }
 >>
>> }
