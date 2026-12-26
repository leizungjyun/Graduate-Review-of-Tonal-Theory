\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 510\pt }
global = { \key g \minor \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { g''16([ f'' e''! f''] a''[ g'' f'' es''!]) | es''16([ d'' cis'' d''] f''[ es'' d'' c''!]) | bes'4 r8 c''16([ d'']) | es''8([ a']) a'-.^([ a'-.]) | bes'4 r8 c''16([ d'']) }
lower = \absolute { d16[ d' bes d'] es[ c' g c'] | f16[ d' bes d'] f[ es' a es'] | <bes d'>16([ f' e'! f'] g'[ f' es'! d']) | c'16[ f' es' f'] <f c'>[ f' es' f'] | <bes d'>16([ f' e'! f'] g'[ f' es'! d']) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
