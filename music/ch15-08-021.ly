\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 510\pt }
global = { \key g \minor \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { bes'8.(^\turn[ c''16] d''[ bes' c'' d'']) | es''8.(^\turn[ f''16] g''[ a''! bes'' g'']) | e''!16([ f'' g'' f''] f''[ es''! d'' c'']) | cis''16([ d'' es'' d''] f''[ es'' d'' c''!]) | bes'8.(^\turn[ c''16] d''[ bes' c'' d'']) | es''16([ f'' g'' a''!] c'''[ bes'' a'' g'']) }
lower = \absolute { d'16[ f' bes f'] as![ f' bes f'] | g16[ es' bes es'] es[ es' bes es'] | f16[ d' bes d'] f[ es' a es'] | <bes d'>4 r | d'16[ f' bes f'] as![ f' bes f'] | g16[ es' bes es'] es[ es' bes es'] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
