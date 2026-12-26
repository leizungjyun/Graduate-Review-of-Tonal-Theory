\version "2.24.4"
\include "common.ily"
\include "finale.ily"
% The analytical beam starts a dotted quarter before the sounding pickup.
silentHead = { \once \override NoteHead.transparent = ##t \once \override Dots.transparent = ##t }
\score {
 \new PianoStaff <<
  \new Staff { \global \set Score.currentBarNumber = #27 s4. \opening \answer }
  \new Staff \absolute {
   \global \clef bass
   << { \stemUp \override Beam.positions = #'(7 . 7)
       \parenthesize c'8.*2[ \silentHead aes8.*2 |
       des'8.*2 \once \omit Stem bes8.*2 | es'8.*2 \parenthesize c'8.*2 |
       f'8.*2 es'8*2 des'8 | c'8.*2] }
      \\ { s4. aes4.^\( | \silentHead des'4._( \silentHead bes4.) |
       \silentHead es'4._( \silentHead c'4.) |
       \silentHead f'4. \silentHead es'4 \silentHead des'8\) |
       \silentHead c'4. } >>
   c'8 aes g | f g es d es f | g aes f e f g |
  }
 >>
}
