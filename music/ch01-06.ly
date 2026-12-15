\version "2.24.4"
\include "common.ily"
\paper { indent = 0 }
global = { \omit Staff.TimeSignature \cadenzaOn
 \override Score.SpacingSpanner.uniform-stretching = ##t
 \set Score.proportionalNotationDuration = #(ly:make-moment 1 1) }
\score {
 \new PianoStaff <<
  \new Staff << \new NullVoice { \repeat unfold 50 { c'1 } } \absolute { \global s1*21 c'1*6 b'1 c''1*6 b''1 c'''1*6 b'''1 c''''1*6
    \ottava #1 b''''1 c'''''1 \bar "||" } >>
  \new Staff \absolute { \clef bass \global c,,1*6 b,,1 c,1*6 b,1 c1*6 b1 c'1*29 }
 >>
}
