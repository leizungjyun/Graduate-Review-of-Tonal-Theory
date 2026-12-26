\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 456\pt }
global = { \key f \minor \time 3/4 \partial 4 }
upper = \absolute { <c' as'>4-.\p | <des' bes'>4( <bes g'>) r | <c' as'>4( <f f'>) <c' f'> | <c' e'!>4^( <c' f'> <c' g'>) | << { bes'4( as') <es'! c''>-. } \\ { c'2 s4 } >> | <f' des''>4( <des' bes'>) r | <es' c''>4( <c' as'>) <es' as'>( | <es' g'>4 <es' as'> <es' bes'>) | << { des''4_( c'') es''\f | es'' es'' es'' | es''2 s4 } \\ { es'2 as'4( | g' as' bes') | des''4_( c'') f''\p } >> }
lower = \absolute { r4 | r4 r f | r4 r <f as>( | <g bes>4 <f as> <e! g>) | <f as>2 r4 | r4 r <as, as> | r4 r <as c'>( | <bes des'>4 <as c'> <g bes>) | <as c'>2 <c' es'>4( | <bes des'> <as c'> <g bes>) | as2 <des bes>4 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
