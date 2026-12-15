\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 472\pt }
global = { \time 4/4 }
\score {
 \new PianoStaff <<
  \new Staff \absolute { \global b'2^"A." c'' | a' g' \bar "||" g'^"B." a' | b' c'' \bar "||"
 a'^"C." g' | f' e' \bar "||" c''^"D." g' | a' d' | e'1 \bar "||" }
  \new Lyrics \lyricmode { "5"2 "6"2 "5"2 "3"2 "5"2 "6"2 "5"2 "6"2 "6"2 "5"2 "6"2 "5"2 "8"2 "5"2 "5"2 "8"2 "8"2 }
  \new Staff \absolute { \clef bass \global e1 | d | c | e | c' | a | c | d | e }
 >>
}
