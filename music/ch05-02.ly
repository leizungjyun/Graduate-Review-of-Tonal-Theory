\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 245\pt }
global = { \time 2/4 \partial 8 }
\score { <<
 \new Staff { \global \tempo "Andantino" e'8 | a'4 c'' | b' e'' | c''8( b') a'4 | b'2 }
 \addlyrics { Es wollt ein Mäd -- chen früh __ auf -- stehn }
 \new PianoStaff <<
  \new Staff { \global r8 | <e' a'>4(\p <e' c''> | <e' b'> <gis' e''> | <e' c''> <e' a'> | <gis' b'>2) }
  \new Staff { \clef bass \global r8 | c'4( a | gis e | a c' | e'2) }
 >>
>> }
