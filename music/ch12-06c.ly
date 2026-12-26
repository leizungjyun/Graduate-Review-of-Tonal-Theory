\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 237\pt }
global = { \key c \minor \omit Staff.TimeSignature }
\layout { \context { \StaffGroup \override StaffGrouper.staff-staff-spacing.basic-distance = #14 } }
\score { \new StaffGroup \with { \omit SystemStartBracket } <<
 \new Staff \with { \magnifyStaff #0.85 } { \global \repeat unfold 2 { g''16([ f''] g''4) as''8 } | bes''8[ as''16 g''] as''8[ g''16 f''] \once \override Flag.stencil = #(lambda (grob) (ly:stencil-add (ly:round-filled-box '(0 . 2.2) '(0 . 0.45) 0) (ly:round-filled-box '(0 . 2.2) '(0.8 . 1.25) 0))) g''16 }
 \new Staff \with { \magnifyStaff #0.85 } { \clef bass \global \repeat unfold 2 { es'16([ d'] es'4) f'8 } | g'8[ f'16 es'] f'8[ es'16 d'] \once \override Flag.stencil = #(lambda (grob) (ly:stencil-add (ly:round-filled-box '(0 . 2.2) '(0 . 0.45) 0) (ly:round-filled-box '(0 . 2.2) '(0.8 . 1.25) 0))) es'16 }
 \new PianoStaff <<
 \new Staff { \global <es' bes' es''>4 r8 <f' bes' d''> <g' bes' es''>4 r8 <f' bes' d''> |
<< { <g' es''>8 r <c'' es''>[ <g' es''>16 <as' d''>] <g' bes' es''>4 } \\ { bes'8[ bes'] f'[ bes'] s4 } >> }
 \new Staff { \clef bass \global g,4 r8 bes, es4 r8 bes, | es4 as,8[ bes,] es4 }
 >>
>> }
