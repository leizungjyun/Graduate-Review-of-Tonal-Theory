\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 177\pt }
global = { \time 4/4 }
\score {
 \new PianoStaff <<
  \new Staff \absolute { \global c''2 e'' | d'' g'' | e''1^"*"  \bar "||" }
  \new Lyrics \lyricmode { "8"2 "3"2 "3"2 "6"2 "5"2 }
  \new Staff \absolute { \clef bass \global c'1 | b | a }
 >>
}
