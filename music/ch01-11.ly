\version "2.24.4"
\include "common.ily"
global = { \time 4/4 }
upper = \absolute {
 \grace dis''8 e''4_\markup { "[" \dynamic f "]" } e''8. e''16 e''4 c''8. a'16 |
 \grace a'8 gis'4 gis'2 d''8.( b'16) |
 e''4 e''8. e''16 e''8 f''16 e'' d'' c'' b' a' |
 \grace a'8 gis'4 gis'2 d''8.( b'16) |
 <c'' e''>8.( <a' c''>16) <c'' e''>4-.
}
lower = \absolute {
 \grace s8 \repeat unfold 2 {
  \repeat unfold 8 { <a c' e'>8 } |
  \repeat unfold 8 { <a b d' e'>8 } |
 }
 <a c' e'>8 a e c
}
\include "piano.ily"
