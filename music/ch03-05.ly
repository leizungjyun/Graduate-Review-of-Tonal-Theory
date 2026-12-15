\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 454\pt }
global = { \key e \major \time 3/4 }
upper = \absolute { \slurUp b'2( e''4 | dis''8[ cis''] b'2) | a'4( b' cis'' | b'8[ a'] gis'2) |
 gis'2( b'4 | a'8[ gis'] fis'2) | fis'4( a' fis' | e'2.) \bar "||" }
lower = \absolute { e,4 <e gis b> q | b, <dis a b> q | dis <fis a b> q | e <gis b> q |
 e, <e gis b> q | dis, <fis a b> q | b,, <dis a b> q | e, <e gis b>2 }
\include "piano.ily"
