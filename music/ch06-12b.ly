\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 354\pt }
global = { \key es \major \time 2/4 }
\score { <<
 \new Staff { \global bes'8.->([\p_\markup\italic "dolce" es''16] g'8) r16 g'16->( |
 as'8.[ c''16)] f'8 r16 f'16( | g'8.[ es'16] bes'16.[ g'32 c''16. as'32]) |
 \parenthesize g'8.([ as'32 g']) f'16([ g']) }
 \new PianoStaff <<
 \new Staff { \global << { bes'4->( g'8) r | as'4->( f'8) r } \\ { <bes es'>4.\p s8 | <bes d'>4. s8 } >> |
 <bes es' g'>4 <es' bes'>8^([ <es' c''>]) | \parenthesize <es' g'>4( <d' f'>8) }
 \new Staff { \clef bass \global g4( es8) r | f4( bes,8) r | es4( g8[ as]) | << { bes8([ a bes]) } \\ { bes,4~ bes,8 } >> }
 >>
>> }
