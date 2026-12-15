\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 434\pt }
global = { \time 6/8 \key g \major \partial 8 }
upper = \absolute { b'8 | e''4 fis''8 g''4 a''8 | b''4 b''8 b''4. | c'''4. c'''4. |
 b''4.~ b''4 b''8 | a''4. a''4 a''8 | g''4 g''8 g''4 g''8 | fis''4. fis''4 fis''8 | e''4. }
\score { \new Staff { \global \upper } }
