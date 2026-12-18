\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 540\pt }
\score { \new Staff { \key d \minor \time 3/4 \omit Staff.TimeSignature << { \voiceOne d''8 r cis'' r r8. <cis'' a''>16 } \\ { \voiceThree e'8.[ d'16] e'8.[ g'16] f'8.[ e'16] } \\ { \voiceTwo a8 r r4 r8. a16 } >> | << { \voiceOne <d'' f''>8 s s2 } \\ { \voiceThree d'8.[ e'16] f'8.[ g'32 a'] bes'8.[ a'16] } \\ { \voiceTwo d'8 s8 s2 } >> | << { \voiceOne <bes' e''>8 r <a' e''> r4 s8 } \\ { \voiceThree g'8.[ f'16] g'8.[ bes'16] a'8.[ g'16] } \\ { \voiceTwo d'8 r cis' r s4 } >> | << { \voiceOne <a' f''>8 r d''8.[ f''16] e''8.[ cis''16] } \\ { \voiceThree f'8.[ e'16] f'8.[ a'16] g'8.[ <e' g'>16] } \\ { \voiceTwo d'8 r bes r r8. c'16 } >> } }
