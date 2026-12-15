\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 261\pt }
global = { \numericTimeSignature \time 4/4 }
\score {
 \new PianoStaff <<
  \new Staff \absolute { \global g'2 e' | f' a' | g' c'' | b'1 \bar "||" }
  \new Lyrics \lyricmode { "5"2 "3"2 "3"2 "5"2 "3"2 "6"2 "3"2 }
  \new Staff \absolute { \clef bass \global c1 | d | e | g }
 >>
}
