\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 468\pt }
global = { \key as \major \time 2/4 \omit Staff.TimeSignature  }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \autoBeamOff bes'8[ des''] c'' bes' | as'4 es'8 r | R2 | des''4. bes'8 | c''[ as'] g' as' | bes'( es''4.~ | es''4) r }
 \addlyrics { man -- cher -- lei Grun -- de. Mor -- gens lacht’ ich vor Lust; }
 \addlyrics { \override LyricText.font-shape = #'italic in so many ways \skip 1 "In the" morning I laugh with joy }
 \new PianoStaff <<
 \new Staff { \global << { fes'8([ bes' es' g']) } \\ { des'4\> des'\! } >> | <c' as'>8([ es' as' bes']) | <c' es' c''>4-> <c' es' c''>8-.( [ <c' es' c''>-.) ] | << { des''4 bes'8[ bes'] } \\ { <des' es'>4-> <des' es'>8[ <des' es'>] } >> | << { c''8[ as' g' as'] } \\ { <c' es'>4-> <c' es'>8[ <c' es'>] } >> | <bes es' g' bes'>4. es'8 | <ces' es' ces''>4\pp <ces' es' as'>8[ <ces' es' as'>] }
 \new Staff { \clef bass \global <des fes>4( es) | as, r | <as, es>4-> <as, es>8-.( [ <as, es>-.) ] | <g, es>4-> <g, es>8[ <g, es>] | <as, es>4-> <as, es>8[ <as, es>] | <es, es>4. es8 | <as, es>4 <as, es>8[ <as, es>] }
 >>
>> }
