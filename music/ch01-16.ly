\version "2.24.4"
\include "common.ily"
\paper { paper-width = 375\pt indent = 0 }
\score { \new Staff \absolute {
 \omit Staff.TimeSignature \cadenzaOn
 <c' c'>1 <c' d'> <c' e'> <c' f'> <c' g'> <c' a'> <c' b'> <c' c''> \bar "||"
} }
