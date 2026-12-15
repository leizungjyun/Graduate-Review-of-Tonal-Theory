\version "2.24.4"
\include "common.ily"
\include "finale.ily"
\score {
 \new PianoStaff <<
  \new Staff { \global \set Score.currentBarNumber = #27 \partial 4. \opening \answer }
  \new Staff \absolute {
   \global \clef bass \partial 4.
   << { \stemUp \override Beam.positions = #'(7 . 7)
       \parenthesize c'8.*2[ | des'8.*2( \once \override Stem.transparent = ##t bes8.*2) | es'8.*2( \parenthesize c'8.*2) |
       f'8.*2 es'8*2 des'8 | c'8.*2] }
      \\ { aes4.( | s2. | s2. | s2. | s4.) } >>
   c'8 aes g | f g es d es f | g aes f e f g |
  }
 >>
}
