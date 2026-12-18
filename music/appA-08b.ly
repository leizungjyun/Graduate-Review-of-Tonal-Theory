\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 535\pt }
\score { \new Staff { \key d \minor \time 3/4 \omit Staff.TimeSignature << { f''4 d''4. d''8 } \\ { <d' f' a'>4 <bes f'>2 } >> | << { bes''4 a''8.[ g''32 f''] g''8.[ e''16] } \\ { <g e' d''>4 <a e' cis''>2\arpeggio } >> | << { <d'' f''>8 s8 s2 } \\ { d'8.[ e'16] f'8.[ g'32 a'] bes'8.[ a'16] } >> | << { \voiceOne <bes' e''>8 r <a' e''> r4 s8 } \\ { \voiceThree g'8.[ f'16] g'8.[ bes'16] a'8.[ g'16] } \\ { \voiceTwo d'8 r cis' r s4 } >> | << { \voiceOne <a' f''>8 r d''8.[ f''16] e''8.[ d''16] } \\ { \voiceThree f'8.[ e'16] f'8.[ a'16] g'8.[ <f' g'>16] } \\ { \voiceTwo d'8 r bes r r8. g16 } >> } }
