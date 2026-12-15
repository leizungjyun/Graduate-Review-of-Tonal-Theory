\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 465\pt }
\score { \new Staff { \omit Staff.TimeSignature \cadenzaOn
 c'1 c'1~ \bar "|" <c' c''>1 \bar "||"
 << { d'1~ \bar "|" <d' c''>1 } \\ { c'1 s1 } >> \bar "||"
 <c' e'~>1 \bar "|" <e' c''>1 \bar "||"
 <c' f'~>1 \bar "|" <f' c''>1 \bar "||"
 <c' g'~>1 \bar "|" <g' c''>1 \bar "||"
 <c' a'~>1 \bar "|" <a' c''>1 \bar "||"
 <c' b'~>1 \bar "|" <b' c''>1 \bar "||"
 <c' c''~>1 \bar "|" c''\breve \bar "||"
} }
