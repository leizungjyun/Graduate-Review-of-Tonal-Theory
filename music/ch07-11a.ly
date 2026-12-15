\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 444\pt }
\score { \new Staff { \omit Staff.TimeSignature \time 3/4 c''4 d'' c'' \bar "|" g' as'? g' \bar "|" e' f' e' \bar "|" e' d' e' \bar "||" g' f' e' \bar "|" e' d' c' \bar "|" c' d' e' \bar "||" g' g' g' \bar "||"  } }
