\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 232\pt }
\score { \new Staff { \clef bass \key g \minor \time 3/4 \omit Staff.TimeSignature
<< { \voiceOne <d bes>4 \omit Stem \override NoteHead.duration-log = #2 es2~ | \undo \omit Stem <\parenthesize es g>4 s2 | <bes, g>4 s2 | <d g>4 fis( \omit Stem a) }
\\ { g,4 s2 | f,4 s2 | es,4 s2 | d,4 s2 }
\\ { \omit Stem s2. | s4 d s | s4 c s | s2. } >> } }
