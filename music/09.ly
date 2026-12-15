\version "2.24.4"
\include "common.ily"
\paper { paper-width = 289\pt indent = 0 }
noS = { \once \omit Stem }
setup = { \key aes \major \omit Staff.TimeSignature \time 2/4 }
\score {
 \new PianoStaff <<
  \new Staff \absolute { \setup \stemUp c''4 \noS aes' | des'' \noS bes' |
    es''4*1/2 \noS des''4*1/2 \noS es''4*1/2 f''4*1/2 | es''4 des'' | c'' s \bar "||" }
  \new Staff \absolute { \setup \clef bass \stemDown aes,4 \noS c | bes, \noS des |
    c4*1/2 \noS f4*1/2 \noS es4*1/2 des4*1/2 | es4 s | aes s }
 >>
}
