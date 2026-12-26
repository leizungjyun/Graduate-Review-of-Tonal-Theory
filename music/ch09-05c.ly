\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 456\pt }
global = { \key as \major \time 3/8 \omit Staff.TimeSignature }
upper = \absolute { << { as'4( bes'8) | des''16.([\sf\> c''32) bes'8-!\!] \acciaccatura c''8 bes'32_([\p a' bes' c'']) } \\ { r8 es'[ <bes es'>] | <c' es' as'>8[ <bes es' g'>] s } >> | <as'! des''>4( <as' c''>8 | <as' bes' f''>8[ <g' bes'> <as' es''>]) | \acciaccatura bes'8 as'32([\p g' as' bes']) <es' as' c''>8_([ <des' g' bes'>]) | <c' as'>4 }
lower = \absolute { << { as4 es8 | es8[ es] r } \\ { r8 c[ g,] | as,[ es,] s } >> | f8([ f' es'] | d'8[ des' c']) | r8 es([ es,]) | as,4 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #14 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
