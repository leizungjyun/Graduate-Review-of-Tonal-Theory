\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 240\pt }
global = { \key bes \major \time 6/8 }
\score { <<
 \new Staff { \global \repeat unfold 2 { f'8.([ g'16) f'8] d'4. } }
 \new PianoStaff <<
 \new Staff { \global { <d' f'>8.[\mp <es' g'>16 <d' f'>8] <bes d'>4. } | <d' f'>8.[ <es' g'>16 <d' f'>8] <bes d'>4. }
 \new Staff { \clef bass \global \repeat unfold 2 { <bes, bes>4 <bes, bes>8 <bes, f>4. } }
 >>
>> }
