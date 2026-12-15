\version "2.24.4"
\include "common.ily"
\include "k545.ily"
global = { \time 4/4 }
upper = {
 \tempo "Allegro"
 c''2 e''4 g'' | b'4. c''16 d'' c''4 r |
 a''2 g''4 c''' | g''4 f''8\trill e''16 f'' e''4 r |
}
lower = { \clef treble \mozartBass }
\include "piano.ily"
