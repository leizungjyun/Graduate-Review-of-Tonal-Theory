\version "2.24.4"
\include "common.ily"
\paper { indent = 0 }
smallNote = { \once \omit Stem \once \omit Flag }
\score {
  \new Staff \absolute {
    \omit Staff.TimeSignature \cadenzaOn \key f \major
    \stemUp \override Beam.positions = #'(3.1 . 3.1)
    \override Slur.direction = #DOWN
    f'8[ ( \smallNote c' ) a'(^\markup\circle "2" \smallNote f')
    c''( \smallNote bes' \smallNote a' \smallNote g')^\markup\circle "4"
    \smallNote g'( \smallNote a' bes')
    \smallNote a'( \smallNote g') a'(^\markup\circle "6" \smallNote f')
    g'\( ( \smallNote c' \smallNote e'\) g') f'] \bar "||"
  }
}
