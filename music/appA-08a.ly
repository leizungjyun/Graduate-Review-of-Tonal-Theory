\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 448\pt }
\score { \new Staff { \key d \minor \time 3/4 \partial 2 << { a'4. a'8 } \\ { <d' f'>2 } >> | << { e''4 e''4. e''8 } \\ { <d' g' bes'>4 <cis' g' a'>2 } >> | << { f''4 d''4. c''8 } \\ { <d' f' a'>4 <bes f'>2 } >> | << { <g' bes'>4 <f' a'> g'16([ f' e' f']) } \\ { g4 a cis' } >> | << { g'16([ e') f'( d']) } \\ { d'8 s } >> << { a'4. a'8 } \\ { <d' f'>2 } >> | << { e''4 e''4. e''8 } \\ { <d' g' bes'>4 <cis' g' a'>2 } >> } }
