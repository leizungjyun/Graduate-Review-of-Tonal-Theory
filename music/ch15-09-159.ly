\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 538\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { f'8[ d''' d''' d'''] d'''16[ bes'' f'' d''] bes''[ f'' d'' bes'] | \afterGrace 15/16 c''1\startTrillSpan { bes'16[ c'']\stopTrillSpan } | bes'8([ bes'']) r bes'' a''([ bes'' c''' d''']) }
lower = \absolute { f16[ es' bes es'] f16[ es' bes es'] f16[ es' bes es'] f16[ es' bes es']  | f16[ f' a f'] f16[ f' a f'] f16[ f' a f'] f16[ f' a f']  | bes8 \clef treble bes'([ a' bes'] c''[ bes' a' as'!]) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
