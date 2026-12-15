\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 345\pt }
global = { \key b \minor \time 6/8 }
\score { <<
 \new Staff \with { \magnifyStaff #4/5 } { \global
  \tempo "A tempo di Minuet"
  b'16.([ cis''32 d''8) cis''] b'[ fis' b'~] |
  b'[ ais' b'] cis''[ fis' fis''] | e''[ d'' cis''] d''[ b'] }
 \new PianoStaff <<
  \new Staff { \global
   <d' fis' b'>4 <cis' e' ais'>8 <b fis' b'>4 r8 |
   <fis' b'>8[ <e' ais'> <d' fis' b'>] <cis' fis' cis''>4 r8 |
   <e' ais' cis''>8[ <d' fis' b'> <fis' cis''>] <fis' b' d''>4 }
  \new Staff { \clef bass \global
   b8[ b, cis] d[ d,] r | d[ cis b,] ais,[ ais] r | fis[ b ais] b[ b,] }
 >>
>> }
