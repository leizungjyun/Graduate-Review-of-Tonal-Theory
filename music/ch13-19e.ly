\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 478\pt }
global = { \key as \major \time 2/4 \omit Staff.TimeSignature  }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \autoBeamOff r4\fermata c''!8^\markup \bold "a tempo" c'' | des''[ bes'] as' g' | es''4 c''8 c'' | des''[ bes'] as' g' | as'4 r | R2*3 | s4 }
 \addlyrics { ist mir selb’ nicht be -- wusst, ist mir selb’ nicht be -- wusst. }
 \addlyrics { \override LyricText.font-shape = #'italic I myself \skip 1 do not know. }
 \new PianoStaff <<
 \new Staff { \global r4\fermata <as c'! es'>8-.[\mf <as c' es'>-.] | << { des'4 <des' es'>8[ <des' es'>] } \\ { <g es'>4-> as8[ <bes des'>] } >> | <as c' es'>4-> <as c' es'>8[ <as c' es'>] | << { des'4 <des' es'>8[ <des' es'>] } \\ { <g es'>4-> as8[ <bes des'>] } >> | <as c' es'>4 <c' es' c''>8[ <c' es' c''>] | << { des''8([ bes']) as'-. g'-. } \\ { <des' es'>4 <des' es'>8[ <des' es'>] } >> | <es' as' es''>4-> <c' es' c''>8[ <c' es' c''>] | << { des''8([ bes']) as'-. g'-. } \\ { <des' es'>4 <des' es'>8[ <des' es'>] } >> | <c' es' as'>4 }
 \new Staff { \clef bass \global r4\fermata <as, es>8-.[ <as, es>-.] | <es, es>4-> es8[ es] | <as, es>4-> es8[ es] | <es, es>4-> es8[ es] | <as, es>4 <es as>8[ <es as>] | <es g>4-> <es as>8[ <es bes>] | <es as c'>4-> <es as>8[ <es as>] | <es g>4-> <es as>8[ <es bes>] | <as, es as>4 }
 >>
>> }
