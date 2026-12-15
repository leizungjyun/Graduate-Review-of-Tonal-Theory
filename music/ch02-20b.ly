\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 370\pt }
\score { \new Staff \absolute {
 \omit Staff.TimeSignature \key c \minor
 \accidentalStyle forget
 <c' es' g' bes'>1 \bar "" <d' f' as' c''>1 \bar "" <es' g' bes' d''>1 \bar "" <f' as' c'' es''>1 \bar "" <g' b' d'' f''>1 \bar "" <as' c'' es'' g''>1 \bar "" <bes' d'' f'' as''>1 \bar "" <b' d'' f'' as''>1 \bar "" <c'' es'' g'' bes''>1 \bar "||"
} }
