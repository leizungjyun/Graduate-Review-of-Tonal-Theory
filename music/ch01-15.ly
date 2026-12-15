\version "2.24.4"
\include "common.ily"
\paper { paper-width = 375\pt indent = 0 }
\score { \new Staff \absolute {
 \omit Staff.TimeSignature \time 2/1
 f'1 f' | f' g' | f' a' | f' b' | f' c'' | f' d'' | f' e'' | f' f'' \bar "||"
} }
