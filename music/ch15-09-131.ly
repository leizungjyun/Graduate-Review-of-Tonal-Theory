\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 552\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { g''4. a''16[ b''!] c'''[ d''' es''' d'''] c'''[ d''' bes''! c'''] | a''16[ bes'' g'' a''] f''[ g'' es'' f''] d''[ es'' f'' g''] a''[ bes'' a'' bes''] | \acciaccatura c'''8 bes''8[ a''16 g''] \acciaccatura a''8 g''8[ f''16 es''] d''4 << { c''8.[\trill bes'32 c''] } \\ { a'4 } >> }
lower = \absolute { r8 g([ g']) f'-! es'-![ es-! es'( d')] | c'8[ bes a f] bes4 d | es4 es' f' f \clef treble  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
