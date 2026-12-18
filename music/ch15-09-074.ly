\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 536\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { c'''8 b''!4 as''! g'' f''8 | f''8([ e''!]) es''!4 r16 es''([ d'' es''] f''[ es'' d'' es'']) | ges''!8.[ es''16] es''8.[\trill d''32 es''] bes''8.[ es''16] es''8.[\trill d''32 es''] }
lower = \absolute { g16[ f' d' f'] g[ f' d' f'] g[ d' b! d'] g[ d' b d'] | g16[ e'! c' e'] g[ es'! c' es'] g[ es' c' es'] g[ es' c' es']  | ges!16[ es' bes! es'] ges16[ es' bes es'] ges16[ es' bes es'] ges16[ es' bes es']  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
