\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 115\pt }
\score { \new Staff { \omit Staff.TimeSignature \cadenzaOn <d' f' as'>1 <d' f' as'! c''> <f' as'! c''> \bar "||" } }
