\version "2.24.4"
\include "common.ily"
leadIn = { \grace { s4 } }
settings = { \time 3/4 }
firstViolin = \absolute {
 \grace { g8([ c']) } e'2.\fz | \grace { g8([ d']) } f'2.\fz |
 \grace { g8([ e']) } g'2\fz c''8( a') | g'4-. c''-. c''-. |
 c''2.( | c''4) cis''-. d''( | d'') f''-. b'-. |
}
secondViolin = \absolute {
 c'2.\f | d'2. | e'2 a'8( f') | e'4 r r | e'( f' g') | a'2. | b'2. |
}
violaPart = \absolute {
 g2(\f c'4) | b( g f) | e-. c'-. f8( a) | c'4-. r r | c'( d' e') | f'2. | g'2. |
}
celloPart = \absolute { c,4-.\f c-. c-. | \repeat unfold 2 { c,4-. c-. c-. | } c,4-. r r | R2.*3 }
\include "quartet.ily"
