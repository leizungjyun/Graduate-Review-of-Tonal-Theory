\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 412\pt }
global = { \key c \minor  }
\layout { \context { \StaffGroup \override StaffGrouper.staff-staff-spacing.basic-distance = #14 } }
\score { \new StaffGroup \with { \omit SystemStartBracket } <<
 \new Staff \with { \magnifyStaff #0.85 } { \global \tempo "Allegro" g''16[_\markup \italic "(f)" c''' g'' es''] g''[ c''' g'' es''] c''[ es'' c'' g'] c''[ es'' c'' g'] |
es'[ g' es' c'] es'[ g' es' c'] g8[ g] g[ g] | g4 r r2 |
g''16[ c''' g'' es''] g''[ c''' g'' es''] as''8[ as''] as''[ as''] }
 \new Staff \with { \magnifyStaff #0.85 } { \clef bass \global c8[_\markup \italic "(f)" c] c[ c] c4 r | c r d'16[ g' d' b] d'[ g' d' b] |
g[ b g d] g[ b g d] d[ g d b,] d[ g d b,] |
c8[ c] c[ c] c'16[ f' c' as] c'[ f' c' as] }
 \new PianoStaff <<
 \new Staff { \global <es' g' c''>4_\markup \italic "(f)" <es' g' c''> <es' g' c''> r |
<c' es' g'>4 r <b d' g'> <b d' g'> | <b d' g'> r <d' g' b'> r |
<es' g' c''> <es' g' c''> <c' f' as'> <c' f' as'> }
 \new Staff { \clef bass \global c8[ c] c[ c] c4 r | c r g,8[ g,] g,[ g,] | g,4 r g, r | c8[ c] c[ c] f[ f] f[ f] }
 >>
>> }
