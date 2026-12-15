\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 405\pt }
\score { \new Staff \absolute {
 \omit Staff.TimeSignature \key c \minor
 \accidentalStyle forget
 <c' es' g'>1 \bar "" <d' f' as'>1 \bar "" <es' g' bes'>1 \bar "" <f' as' c''>1 \bar "" <f' a' c''>1 \bar "" <g' bes' d''>1 \bar "" <g' b' d''>1 \bar "" <as' c'' es''>1 \bar "" <bes' d'' f''>1 \bar "" <b' d'' f''>1 \bar "" <c'' es'' g''>1 \bar "||"
} }
