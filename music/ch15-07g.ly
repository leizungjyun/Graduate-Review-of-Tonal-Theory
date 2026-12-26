\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 516\pt }
global = { \key f \major \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { <bes'! bes''!>4 r8 g'([ a' bes'] | c''[ bes' c'' a' bes' c'']) | << { r4 r8 e''([ f'' g'']) } \\ { d''8[\< c'' d'' bes' c'' d'']\! } >> | <e'' a''>8([\< <d'' g''> <e'' a''> <c'' f''> <d'' g''> <e'' g''>])\! | <f'' bes''>([\ff\> <e'' a''> <d'' g''> <e'' a''> <d'' g''> <c'' f''>] | <bes' e''>[ <c'' f''> <bes' e''> <a' d''> <g' c''> <a' d''>])\! | <g' d''>2._(\p | <f' b'!> | <e' bes'!>)\pp }
lower = \absolute { \clef treble g'8([ f' g' e' f' g'] | a'[ g' a' f' g' a']) | bes'([ a' bes' g' a' bes']) | c''([ bes' c'' a' bes' c'']) | d''([ c'' bes' c'' bes' a'] | g'[ a' g' f' e' f']) \clef bass | c'2.( | bes | a) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
