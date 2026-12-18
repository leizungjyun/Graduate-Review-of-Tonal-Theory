\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 525\pt }
global = { \key g \minor \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { \acciaccatura g''8 f''16([ es''] es''8) r16 es'''32([ d''' f''' es''' d''' c''']) | b''!16([ c''' bes''! as''!] g''[ f'' as'' d'']) | es''4 r8 f''16([ g'']) | as''!8([ d'']) d''-.([ d''-.]) | es''4 r8 d''16([ es'']) }
lower = \absolute { r8 <g' bes'>[ <g' bes'> <g' bes'>] | <as'! c''>4 <bes f' as'> | <es' g'>16[ bes'( a'! bes'] c''[ bes' as'! g']) | f'16[ bes' as'! bes'] <bes f'>[ bes' as' bes'] | es'16[ g'( fis' g'] as'![ g' f'! es']) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \global \grace { s8 } \lower }
>> }
