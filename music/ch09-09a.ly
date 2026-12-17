\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 446\pt }
global = { \key bes \major \time 6/8  }
\score { <<
\new Staff { \global f'8.([ g'16) f'8] d'4. | f'8.([ g'16) f'8] d'4. | c''4 c''8 a'4. | bes'4 bes'8 f'4. }
\addlyrics { Si -- lent night, ho -- ly "night!" All is calm, all is "bright." }
\addlyrics { Si -- lent night, ho -- ly "night!" Shep -- herds quake at the "sight!" }
\new PianoStaff <<
 \new Staff { \global <d' f'>8.[\mp <es' g'>16 <d' f'>8] <bes d'>4. | <d' f'>8.[ <es' g'>16 <d' f'>8] <bes d'>4. | <f' c''>4 q8 <es' a'>4. | <d' bes'>4 <d' f' bes'>8 <d' f'>4. }
 \new Staff { \clef bass \global <bes, bes>4 q8 <bes, f>4. | <bes, bes>4 q8 <bes, f>4. | <f a>4 q8 <f c'>4. | <bes, bes>4 q8 q4. }
>>
>> }
