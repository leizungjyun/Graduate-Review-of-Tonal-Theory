\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 560\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { a''!8-![ c'''-!] es'''4~ es'''16[ f''' d''' es'''] c'''[ d''' bes'' c'''] | a''16[ bes'' c''' bes''] a''[ bes'' c''' d'''] es'''[ d''' c''' bes''] a''[ g'' f'' es''] | es''8[\trill d''] d''4~ d''8 d''( d'''[ c''']) }
lower = \absolute { f16[ es' c' es'] f16[ es' c' es'] f16[ es' c' es'] f16[ es' c' es']  | f16[ es' c' es'] f16[ es' c' es'] f16[ c' a c'] f16[ c' a c']  | fis16[ c' a c'] fis16[ c' a c'] fis16[ c' a c'] fis16[ d' a d'] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
