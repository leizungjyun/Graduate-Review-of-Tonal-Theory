\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 510\pt }
global = { \key es \major \time 9/8 }
\score { <<
 \new Staff { \global \autoBeamOff es''8 d'' es'' bes'4. g' | f'8 e' f' c''4.~ c'' |
 bes'8 d'' c'' c'' bes' as' as' g' f' | g'4.~ g'~ g' }
 \addlyrics { Beau -- ti -- ful dream -- "er," wake un -- to "me," __ Star -- light and dew -- drops are wait -- ing for "thee;" __ }
 \new PianoStaff <<
  \new Staff { \global r8 g[ bes] g'[ bes g] es'[ bes g] | r as[ c'] as'[ c' as] f'[ c' as] |
 r as[ bes] f'[ bes as] d'[ bes as] | r g[ bes] g'[ bes g] es' }
  \new Staff { \clef bass \global <es, es>2. r4. | <as,, as,>2. r4. | <bes,, bes,>2. r4. | <es, es>2. r4. }
 >>
>> }
