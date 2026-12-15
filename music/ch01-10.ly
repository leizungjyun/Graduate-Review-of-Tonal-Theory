\version "2.24.4"
\include "common.ily"
\paper { indent = 0 }
\score { \new Staff \absolute { \omit Staff.TimeSignature \cadenzaOn c'1 d' e' f' g' a' b' c'' } }
