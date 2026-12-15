\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 277\pt }
\score { \new Staff \absolute {
 \omit Staff.TimeSignature \cadenzaOn
 <c' es' ges'>1 <c' es'! g'!> <c' e'! g'> <c' e' gis'> \bar "||"
} }
