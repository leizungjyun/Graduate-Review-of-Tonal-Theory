\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 581\pt }
global = { \time 6/8 \omit Staff.TimeSignature\key c \minor  }
upper = \absolute { <es'' es'''>4.^( <des'' des'''>4. | <c'' c'''>16[ bes'' as'' g'' f'' es''] d''![ c'' bes' as' g' f'] | es'4.) r8 fis'([\p g']) | g''16([ f''! es''8 d''] c''[ b' c'']) | as''16([ g'' f''8 es''] d''[ cis'' d'']) }
lower = \absolute { g16([ bes es' bes es' bes]) g([ bes e'! bes e' bes]) | <as f'>4 r8 <bes, bes>4. | es8([ g bes] es') r r \clef treble | r g'([ f'] es'[ d' es']) | r as'([ g'] f'[ e'! f']) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
