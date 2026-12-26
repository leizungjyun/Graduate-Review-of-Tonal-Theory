\version "2.24.4"
\include "common.ily"
\paper { ragged-last = ##t }
global = { \time 4/4 \key c \minor }
upper = \absolute {
 \repeat unfold 2 { c''16 es' d' es' c' es' d' es' } |
 \repeat unfold 2 { as'16 f' e' f' c' f' e' f' } |
 b'16 f' es'! f' d' f' es' f' b' f' es' f' d' f' es' f' | \break
 \repeat unfold 2 { c''16 g' f' g' es' g' f' g' } |
}
lower = \absolute {
 \repeat unfold 2 { c16 g f g es g f g } |
 \repeat unfold 2 { c16 as g as f as g as } |
 \repeat unfold 2 { c16 as g as f as g as } |
 \repeat unfold 2 { c16 es d es g es d es } |
}
\include "piano.ily"
