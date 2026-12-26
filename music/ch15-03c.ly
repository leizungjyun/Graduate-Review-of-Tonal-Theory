\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 484\pt }
global = { \key f \major \time 6/4 \omit Staff.TimeSignature }
upper = \absolute { << { cis'4( e') e'( a') a'( b'!) } \\ { cis'2\> <a cis' e'> <c'! e' a'>\! } >> | << { <a' a''>4(\p\< g'' a'' <f' f''>\! e'' f'') } \\ { f''4 <g' e''>8[ c''] a'4 d''_\markup \italic "più espress." <e' c''>8[ a'] f'4 } \\ { s4 e''2 s4 c''2 } >> | << { <d' d''>4( <f' f''> <e' e''>8[ <d' d''>] <f' f''>4 <c' c''> <a g' bes'>) } \\ { c''4 bes' bes' a'2 s4 } >> }
lower = \absolute { << { <a, e a>2 a, a, } \\ { a,,1. } >> | << { <f, c>8_([ f]) c2 <d, a,>8_([ d]) a,2 } \\ { s4 c8([ e c' a]) s4 a,8([ c a f]) } >> | << { bes,8([ f d' bes f bes,]) c([ f a f d bes,]) } \\ { bes,2~ bes,8[ bes,] f,2 g,4 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #17 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
