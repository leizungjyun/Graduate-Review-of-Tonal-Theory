\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 405\pt }
global = { \key bes \major \time 2/4 }
upper = \absolute { bes'8.\trill[\f c''32 d''] \tuplet 3/2 8 { bes'16([ a' c'' bes' a' es'']) | c''([ bes' d'' c'' bes' f'']) } d''8 r | <bes' es'' g''>8\arpeggio[ <bes' d'' f''>\arpeggio] f''32([ bes'' a'' bes'' d''' bes'' a'' bes'']) | \acciaccatura f''8 <c'' es''>8[ <bes' d''>] r4 }
lower = \absolute { <bes d'>4 <c' es'> | <d' f'> r | <es es'>8[ <bes, bes>] r4 | <f, f>8[ <bes, bes>] r4 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
