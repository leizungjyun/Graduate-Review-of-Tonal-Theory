\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 468\pt }
global = { \key as \major \time 2/4 \omit Staff.TimeSignature  }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \autoBeamOff r4 es''8 es'' | es''2 | es''4 es'' | fes''2 | es''4 r | ces''4. ces''8 | es''4 es''8 es'' | as'4.( bes'8) | ces''4 r }
 \addlyrics { und wa -- rum ich nun wei -- ne bei des A -- ben -- des Schei -- ne }
 \addlyrics { \override LyricText.font-shape = #'italic and \skip 1 "why I" weep now \skip 1 "In the" evening glow, }
 \new PianoStaff <<
 \new Staff { \global << { des''4 bes'8[ bes'] } \\ { <des' es'>4 <des' es'>8[ <des' es'>] } >> | << { des''4 bes'8[ bes'] } \\ { <des' es'>4-> <des' es'>8[ <des' es'>] } >> | << { des''4 bes'8[ bes'] } \\ { <des' es'>4->_\markup \italic "decresc." <des' es'>8[ <des' es'>] } >> | << { des''4 bes'8[ bes'] } \\ { <des' es'>4-> <des' es'>8[ <des' es'>] } >> | << { des''4 bes'8[ bes'] } \\ { <des' es'>4-> <des' es'>8[ <des' es'>] } >> | <ces'~ fes' as'>2( | <ces' es' ges'> | <as c' fes'>)_\markup \italic "dim." | <as ces' es'> }
 \new Staff { \clef bass \global <g, es>4 <g, es>8[ <g, es>] | <es g>4-> <es g>8[ <es g>] | <es g>4-> <es g>8[ <es g>] | <es g>4-> <es g>8[ <es g>] | <es g>4-> <es g>8[ <es g>] | fes2^( | ces | des) | as, }
 >>
>> }
