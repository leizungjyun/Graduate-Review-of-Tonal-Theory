\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 212\pt }
global = { \key bes \major \omit Staff.TimeSignature \time 2/4 }
bottom = \absolute { c2 \bar "||" f \bar "||" d \bar "||" des \bar "||" }
\score { <<
 \new PianoStaff <<
  \new Staff { \global << { as'2 as' b' bes' } \\ { es'2 d' gis' f' } >> }
  \new Staff { \clef bass \global \bottom }
 >>
 \new Staff { \clef bass \global \bottom }
 >>
}
