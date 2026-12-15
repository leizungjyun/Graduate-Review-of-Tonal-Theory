\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 286\pt }
global = { \omit Staff.TimeSignature \cadenzaOn \key e \major \omit Stem \slurDown \phrasingSlurDown }
upper = \absolute { b'4\( ( e'') \bar "|" dis''( cis'' b')\) \bar "|" a'( b' cis'') \bar "|"
 b'( a' gis'~) \bar "|" gis'( b') \bar "|" a'( gis' fis'~) \bar "|" fis'( a') \bar "|" e' \bar "||" }
\score { \new Staff { \global \upper } }
