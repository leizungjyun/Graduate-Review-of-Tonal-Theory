\version "2.24.4"
\include "common.ily"
\paper { paper-width = 189\pt indent = 0 }
\score {
 \new Staff \absolute {
  \key aes \major \clef bass \omit Staff.TimeSignature \time 2/4
  \stemDown aes,4(^"3rd" \once \omit Stem c) |
  bes,(^"3rd" \once \omit Stem des) | c s \bar "||"
 }
}
