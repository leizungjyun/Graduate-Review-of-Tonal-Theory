\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 462\pt }
global = { \key as \major \time 2/4 \omit Staff.TimeSignature  }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \autoBeamOff c''8([ f'']) es'' es'' | es''([ des'']) c'' c'' | bes'8([ des'']) c'' bes' | as'4 es'8 r | c''8([ f'']) es'' es'' | es''([ des'']) c'' c'' }
 \addlyrics { La -- chen und Wei -- nen zu jeg -- li -- cher Stun -- de ruht bei der lieb auf so }
 \addlyrics { \override LyricText.font-shape = #'italic Laughter \skip 1 and \skip 1 tears \skip 1 at any \skip 1 hour \skip 1 rest \skip 1 on love }
 \new PianoStaff <<
 \new Staff { \global c''8([ f'' es'' bes'] | as'[ des'' c'' as']) | << { fes'8([ bes' es' g']) } \\ { des'4\> des'\! } >> | <c' as'>8([ es' as' bes']) | c''8([ f'' es'' bes'] | as'[ des'' c'' as']) }
 \new Staff { \clef bass \global as'4( g' | f' es') | <des fes>4( es) | as, r | as'4( g' | f' es') }
 >>
>> }
