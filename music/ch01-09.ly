\version "2.24.4"
\include "common.ily"
\paper { system-system-spacing.basic-distance = #17 }
\include "k545.ily"
global = { \time 4/4 }
upper = \absolute {
 \tempo "Allegro"
 c''2_\markup\italic "(dol.)" e''4 g'' | b'4.( c''16 d'') c''4 r |
 a''2 g''4 c''' | g''4 f''8(\trill e''16 f'') e''4 r | \break
 a'8_\markup { "(" \dynamic f ")" } b'16 c'' d'' e'' f'' g'' a'' g'' f'' e'' d'' c'' b' a' |
 g'8 a'16 b' c'' d'' e'' f'' g'' f'' e'' d'' c'' b' a' g' |
 f'8 g'16 a' b' c'' d'' e'' f'' e'' d'' c'' b' a' g' f' |
 e'8 f'16 g' a' b' c'' d'' e'' d'' c'' b' a' g' f' e' |
}
lower = \absolute {
 \clef treble
 \mozartBass
 f'4 r r \clef bass <f c'> | <e c'> r r <e c'> |
 <d c'> r r <d b> | <c c'> r r <c e> |
}
\include "piano.ily"
