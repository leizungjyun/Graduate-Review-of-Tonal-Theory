\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 407\pt }
global = { \key g \minor \time 3/8 \omit Staff.TimeSignature  }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \autoBeamOff fis''8.([ d''16]) c'' a' | bes'4 r16 d'' | d''4 c''16 bes' | as'([ es'']) as'8. g'16 | fis'16([ a'! d'' c'']) bes' a' | g'4 r8 | r4. }
 \addlyrics { Au -- gen sich zu und schluch -- zen und sin -- gen die see -- le zur Ruh. }
 \addlyrics { \override LyricText.font-shape = #'italic shut their eyes \skip 1 and sob and sing \skip 1 \skip 1 to rest the soul. }
 \new PianoStaff <<
 \new Staff { \global r8 <a fis'>4 | r8 <bes g'>4 | r8 <bes g'>4 | r8 <c' es' as'>4 | r8 <a! fis'>4 | r8 <bes g'>4 | r8 <bes g'>4 }
 \new Staff { \clef bass \global << { es8( d4) } \\ { g,4. } >> | <g, d>4. | <g, d>4. | <c, c>4. | <d, d>4. | <g, d>4. | <g, d>4. }
 >>
>> }
