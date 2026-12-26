\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 593\pt }
global = { \time 6/8 \omit Staff.TimeSignature\key c \minor  }
upper = \absolute { g''16([\p f'' es''8 d''] c''[ b' c'']) | as''16([ g'' f''8 es''] d''[ cis'' d'']) | d'''16([ c'''! b''!8 as''!] \grace { g''16_\([ as'' bes''!] } as''8\)[ g'' f''] | es''16[ f'' es'' d'' es'' f''] g''4) r8 | c'''16([\f bes'' as'' g'' f'' es''] d''[ c'' bes' as' g' f']) }
lower = \absolute { \clef treble r8 g'([ f'] es'[ d' es']) | r as'([ g'] f'[ e'! f']) \clef bass | r d'([ c'] b![ d' g]) | c'4(~ c'16[ d'] es'4) r8 | <bes,! d f>2. }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
