\version "2.24.4"
\include "common.ily"
\paper { paper-width = 375\pt }
global = { \time 3/4 \partial 4 }
upper = \absolute {
 e'4( | a'8^> b' c''4) c'' |
 d''8(-> e'' f''2) | b'8(-> c'' d'' a'' g'' f'') |
 \grace { e''8[ f''] } e''8(-> dis'' e''2) |
}
lower = \absolute {
 r4 | a,,4 <a c' e'> <a c' e'> | d, <a d' f'> <a d' f'> |
 g, <g b f'> <g b f'> | c <g c' e'> <g c' e'> |
}
\include "piano.ily"
