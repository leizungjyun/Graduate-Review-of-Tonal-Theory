\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 488\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { es'''8-![ bes'16( d''] c''[ es'' d'' f'']) es''[ bes' f'' bes'] g''[ bes' a''! bes'] | bes''16[ c''' d''' c'''] bes''[ as''! g'' fis''] g''[ f''! es'' d''] c''[ bes' a'! g'] }
lower = \absolute { \clef treble <bes g'>8 r a'!([ as'!]) g'[ d' es' c'] \clef bass  | <d d'>4 r <es es'> r }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
