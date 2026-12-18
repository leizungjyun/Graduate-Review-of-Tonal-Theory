\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 520\pt }
global = { \key g \minor \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { d''8 r8 r16 as''!16([ g'' f''] | es''8) r16 f'''( es'''[ f''' es''' d'''] | b''!16[ c''' bes''! as''!] g''[ f'' c''' bes'']) | as''!8([ g'']) r16 g''32([ f'' bes'' g'' f'' es'']) | \acciaccatura f''8 es''16([ d''] d''8) r16 as''!32([ g'' bes'' as'' g'' f'']) }
lower = \absolute { \clef treble r8 <f' as'!>[ <f' as'>] r | r8 <g' bes'>[ <g' bes'> <g' bes'>] | <as'! c''>4 <bes' d''> | r8 <es' bes'>[ <es' g'>] r | r8 <f' as'!>[ <f' as'>] r }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
