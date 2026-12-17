\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 450\pt }
global = { \time 3/8 \key g \minor  }
upper = \absolute { \bar ".|:" bes'16[ f' bes' d'' c'' es''] | d''8[ bes' a'] | bes'16[ f' bes' d'' c'' bes'] |
a'16^\prall[ g'] f'4 | c''16[ g' c'' es'' d'' f''] | es''[ c'' es'' g'' b'! d''] }
lower = \absolute { bes,4 r8 | bes16[ f bes d' c' es'] | d'8[ d es] | f8.[ f16 es d] | es8[ c' b] | c'[ c d] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
