\version "2.24.4"
\include "common.ily"
\include "figures-two.ily"
\paper { indent = 0 paper-width = 239\pt }
\score { << \new Staff { \clef bass \setting \bassLine } \new FiguredBass { \bassFigures } >> }
