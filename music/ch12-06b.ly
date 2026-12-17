\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 451\pt }
global = { \key c \minor \omit Staff.TimeSignature }
\layout { \context { \StaffGroup \override StaffGrouper.staff-staff-spacing.basic-distance = #14 } }
\score { \new StaffGroup \with { \omit SystemStartBracket } <<
 \new Staff \with { \magnifyStaff #0.85 } { \global f''16[ bes'' f'' d''] f''[ bes'' f'' d''] g''8[ g''] g''[ g''] |
as''16[ c''' as'' es''] as''[ c''' as'' es''] f''[ g'' g'' as''] as''[ g'' g'' f''] |
f''[ g'' g'' as''] as''[ g'' g'' f''] f''[ bes'' f'' d''] f''[ bes'' f'' d''] |
g''[ bes'' g'' es''] g''[ bes'' g'' es''] f''[ bes'' f'' d''] f''[ bes'' f'' d''] }
 \new Staff \with { \magnifyStaff #0.85 } { \clef bass \global d'8[ d'] d'[ d'] bes16[ es' bes g] bes[ es' bes g] |
c'8[ c'] c'[ c'] d'16[ es' es' f'] f'[ es' es' d'] |
d'[ es' es' f'] f'[ es' es' d'] d'[ f' d' bes] d'[ f' d' bes] |
es'[ g' es' bes] es'[ g' es' bes] d'[ f' d' bes] d'[ f' d' bes] }
 \new PianoStaff <<
 \new Staff { \global <d' f' bes'>4 <d' f' bes'> <bes es' g'> <bes es' g'> |
<c' es' as'> <es' as'> <d' f' bes'> r |
<d' f' bes'> r <d' f' bes'> <f' bes' d''> |
<es' bes' es''> r <d' f' bes'> <f' bes' d''> }
 \new Staff { \clef bass \global bes,8[ bes,] bes,[ bes,] es[ es] es[ es] |
as,[ as,] c[ c] bes,4 r | bes, r bes, as, | g, r bes, as, }
 >>
>> }
