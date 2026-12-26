\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 534\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { << { d''8([ c'') c''( bes']) d''([ c'') c''( a']) } \\ { es'8([ g' d' f']) es'([ g' c' es']) } >> | << { bes'8[ c''16 d''] es''[ f'' g'' a''] bes''[ c''' d''' es'''] f'''8[ f'''] } \\ { <d' f'>4 s2. } >> | << { f'''8 es'''4 d'''8 d'''[ c''' bes'' a''] } \\ { f''2~ f''8[ es'' d'' c''] } >> | << { bes''4 s4 r4 \acciaccatura g'8 f'8_([ es'16 d']) } \\ { d''4 bes' s2 } >> }
lower = \absolute { s1 | s4 r4 r2 | a4 bes es f | r8 bes,-![ d-! f-!] bes4-. r4 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
