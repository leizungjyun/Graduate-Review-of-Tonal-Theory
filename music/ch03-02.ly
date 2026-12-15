\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 242\pt }
global = { \omit Staff.TimeSignature \cadenzaOn  }
upper = \absolute { \stemUp c''2 b' a' g' f' e' d' c' \bar "||" }
lower = \absolute { c\breve~ c }
\include "piano.ily"
