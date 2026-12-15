\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 407\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
\score {
 \new PianoStaff <<
  \new Staff \absolute { \global g'1 f' a' g' f' g' a' b' c'' \bar "||" }
  \new Lyrics \lyricmode { "5"1 "3"1 "3"1 "3"1 "6"1 "8"1 "3"1 "6"1 "8"1 }
  \new Staff \absolute { \clef bass \global c1 d f e a g f d c }
 >>
}
