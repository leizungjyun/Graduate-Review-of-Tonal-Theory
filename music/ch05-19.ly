\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 465\pt }
\score { \new Staff { \omit Staff.TimeSignature \cadenzaOn
 c'1 c'1~ \bar "|" <c' c''>1 \bar "||"
 c'1 d'1_~ \bar "|" <d' c''>1 \bar "||"
 <c' e'~>1 \bar "|" <e' c''>1 \bar "||"
 <c' f'~>1 \bar "|" <f' c''>1 \bar "||"
 <c' g'~>1 \bar "|" <g' c''>1 \bar "||"
 <c' a'~>1 \bar "|" <a' c''>1 \bar "||"
 <c' b'_~>1 \bar "|" <b' c''>1 \bar "||"
 <c' c''_~>1 \bar "|" <c'' \tweak X-offset #1.45 c''>1 \bar "||"
} }
