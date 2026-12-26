\version "2.24.4"
\include "common.ily"
\paper { ragged-last = ##t }
global = { \time 4/4 \key c \minor \omit Staff.TimeSignature \set Score.currentBarNumber = #23 }
upper = \absolute {
 \repeat unfold 2 { fis'16 c' b c' a c' b c' } |
 \repeat unfold 2 { g'16 c' b c' d' c' b c' } |
 \repeat unfold 2 { as'16 c' b c' d' c' b c' } | \break
 s1 | s2 \stemDown es'16 c' g' es'
}
lower = \absolute {
 \repeat unfold 2 { g,16 es d es c es d es } |
 \repeat unfold 4 { g,16 es d es f es d es }
 g,16[ b, d] \stemUp f \stemNeutral as[ f e f] b[ f d' b] as[ f e f] |
 g,16[ c es] \stemUp g \stemNeutral c'[ g fis g] s4
}
\include "piano.ily"
