\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 472\pt }
global = { \time 4/4 }
\score {
 \new PianoStaff <<
  \new Staff \absolute { \global e''2 d''^"P" | c'' b' | a' b'^"P" | c'' g' | f' e' | d' f' | g' a'^"P" | b'1 | c''1 \bar "||" }
  \new Lyrics \lyricmode { "3"2 \markup\circle "2"2 "6"2 "5"2 "3"2 \markup\circle "4"2 "6"2 "3"2 "6"2 "5"2 "6"2 "8"2 "3"2 \markup\circle "4"2 "6"2 \skip 2 "8"2 }
  \new Staff \absolute { \clef bass \global c1 | e | f | e | a | f | e | d | c }
 >>
}
