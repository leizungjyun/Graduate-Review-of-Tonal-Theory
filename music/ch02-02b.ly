\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 472\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
\score {
 \new PianoStaff <<
  \new Staff \absolute { \global c''1^"C." b' a' b' c'' e'' d'' c'' \bar "||" }
  \new Lyrics \lyricmode { "6"1 "6"1 "6"1 "6"1 "6"1 "6"1 "6"1 "6"1 }
  \new Staff \absolute { \clef bass \global e1 d c d e g f e }
 >>
}
