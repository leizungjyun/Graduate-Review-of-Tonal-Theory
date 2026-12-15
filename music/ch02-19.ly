\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 375\pt }
\score { \new Staff \absolute {
 \omit Staff.TimeSignature \key c \major \clef bass
 \accidentalStyle forget
 <g, b, d f>1 \bar "" <b, d f g>1 \bar "" <d f g b>1 \bar "" <f g b d'>1 \bar "||"
} }
