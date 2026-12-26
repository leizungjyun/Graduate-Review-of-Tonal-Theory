\version "2.24.4"
\include "common.ily"
\paper { paper-width = 320\pt indent = 0 }
\score {
 \new Staff \absolute {
  \key aes \major \omit Staff.TimeSignature \cadenzaOn
  << { \stemUp \override Beam.positions = #'(4.5 . 4.5)
  c''8[^\markup\circle "1" \bar "|" des''^\markup\circle "2" \bar "|"
  es''^\markup\circle "3" des''_( es'' f'') \bar "|"
  es''^\markup\circle "4" des'' \hideNotes \repeat unfold 8 { c''8 } \unHideNotes
  \bar "|" c'']^\markup\circle "5" \bar "||" }
  \\ { s1 \stemDown c''8[ des'' es'' des'' es'' f'' es'' des''] s8 } >>
 }
}
