\version "2.24.4"
\include "common.ily"
\paper { paper-width = 345\pt indent = 0 }
\score {
 \new Staff \absolute {
  \omit Staff.Clef \time 3/4 \stemUp
  \set Score.proportionalNotationDuration = #(ly:make-moment 1/8)
  a'4 a' a' | a'2 a'4 | a'4_> a' a'_> | a' a'_> a' | a'2_> a'4 | a'2. \bar "||"
 }
}
