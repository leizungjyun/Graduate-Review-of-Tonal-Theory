\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 413\pt }
global = { \key g \minor \time 3/8  }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \autoBeamOff \tempo "Mässig" R4.*2 | d''8.^\markup \bold "(Der Müller)" d''16 c'' bes' | a'16([ d'']) a'8. d''16 | fis''8.([ d''16]) c'' a' | bes'4 r16 bes' }
 \addlyrics { Wo ein treu -- es Her -- ze in Lie -- be ver -- geht, da }
 \addlyrics { \override LyricText.font-shape = #'italic Where a true \skip 1 heart \skip 1 wastes \skip 1 away \skip 1 "in love," }
 \new PianoStaff <<
 \new Staff { \global r8_\markup \dynamic "(p)" <bes g'>4 | r8 <bes g'>4 | r8 <bes g'>4 | r8 <a fis'>4 | r8 <a fis'>4 | r8 <bes g'>4 }
 \new Staff { \clef bass \global <g, d>4. | <g, d>4. | <g, d>4. | <g, d>4. | << { es8( d4) } \\ { g,4. } >> | <g, d>4. }
 >>
>> }
