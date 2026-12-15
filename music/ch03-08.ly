\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 235\pt }
global = { \key f \major \time 3/4 }
upper = \absolute { \slurDashed a''4( f'' d'' | bes''2 a''4) | g''4 f''4. g''8 | e''2 d''4 }
lower = \absolute { d'4 d2 | g2 f4 | cis4 d g, | a,2 d4 }
\include "piano.ily"
