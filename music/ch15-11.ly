\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 215\pt }
\score { \new Staff { \clef bass \key bes \major \omit Staff.TimeSignature \cadenzaOn
\omit Stem f4 g ges f fis g f? es d c' f( bes) \bar "||" } }
