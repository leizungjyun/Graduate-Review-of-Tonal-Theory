\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 397\pt }
\score { \new Staff \absolute {
 \omit Staff.TimeSignature \key c \major
 \accidentalStyle forget
 <c' e' g' b'>1 \bar "||" <c' e' g' bes'>1 \bar "||" <c' es' g' bes'>1 \bar "||" <c' es' ges' bes'>1 \bar "||" <c' es' ges' beses'>1 \bar "||"
} }
