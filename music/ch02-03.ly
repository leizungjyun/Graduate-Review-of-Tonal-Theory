\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 472\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
\score {
 \new PianoStaff <<
  \new Staff \absolute { \global g'1^"A." c''^"*" a' g' d''^"*" c'' g'^"*" \bar "||"
 d''^"B." c''^"*" b' c''^"*" \bar "||" a'^"C." g'^"*" g' a'^"*"  \bar "||" }
  \new Lyrics \lyricmode { "3"1 "5"1 "3"1 "3"1 "5"1 "6"1 "5"1 "5"1 "8"1 "3"1 "8"1 "3"1 "5"1 "6"1 "5"1 }
  \new Staff \absolute { \clef bass \global e1 f f e g e c g' c' g c' f' c' b d' }
 >>
}
