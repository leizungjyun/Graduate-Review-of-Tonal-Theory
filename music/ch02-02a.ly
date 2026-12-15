\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 472\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
\score {
 \new PianoStaff <<
  \new Staff \absolute { \global e''1^"A." f'' a'' g'' f'' e'' \bar "||" c''^"B." d'' e'' d'' \bar "||" }
  \new Lyrics \lyricmode { "3"1 "6"1 "3"1 "8"1 "6"1 "3"1 "6"1 "5"1 "3"1 "5"1 }
  \new Staff \absolute { \clef bass \global c'1 a f g a c' e g c' g }
 >>
}
