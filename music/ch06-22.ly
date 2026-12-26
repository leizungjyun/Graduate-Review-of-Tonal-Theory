\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 294\pt }
global = { \key d \minor \time 3/2 \partial 2 }
\score { <<
 \new Staff { \global a''2 | g'' f'' e'' | f'' e''2. e''4 | d''1 f'2~ | f' g'2. a'4 \bar "||" a'1. \bar "||" }
 \new Staff { \global cis''2 | d''1.~ | d''2 d''2. cis''4 | d''1 a'2~ | a' d'2. cis'4 | cis'!1. }
 \new PianoStaff <<
 \new Staff { \global <a' cis''>2 | <g' d''> <a' d'' f''> <bes' d'' e''> |
 << { <a' d'' f''>2 <a' e''>1 } \\ { s2 d''2. cis''4 } >> |
 <a' d'' f''>1 <f' a' d''>2~ | <f' a' d''> <d' g' d''>1 | <e' a' cis''>1. }
 \new Staff { \clef bass \global a2 | bes a g | a a,1 | d1 d2~ | d bes,1 | a,1. }
 >>
>> }
