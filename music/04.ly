\version "2.24.4"
\include "common.ily"
\paper { indent = 0 }
sN = { \once \omit Stem }
\score {
 \new Staff \absolute {
  \omit Staff.TimeSignature \key f \major \cadenzaOn \stemUp
  \override Beam.positions = #'(3.6 . 3.6)
  \slurDown
  f'8[( \sN g') \sN e'( \sN f' g')
  a'\(^\markup\circle "3" ( \sN bes') a'\)( \sN g' \sN f')
  g'(^\markup\circle "5" \sN f' \sN e') f'
  c''(^\markup\circle "7" \sN bes' \sN a') bes'( \sN a' \sN g')
  a'(^\markup\circle "11" \sN bes') \sN a'( \sN g' \sN f')
  a'( \sN bes' \sN c'') \sN d''(^\markup\circle "13" \sN bes')
  a' g' f'] \bar "||"
 }
}
