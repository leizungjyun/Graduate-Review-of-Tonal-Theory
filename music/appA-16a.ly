\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 535\pt }
global = { \key g \major \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { g'16[ d' b d' b g] s4. | s2. | s4. s4 d'''8^\markup "L.H." | b''4 b''8 a''4 a''8 }
lower = \absolute { g4 r8 << { fis16[ a d' a fis a] } \\ { r8 r d } >> | << { g16[ b d' b g b] fis[ c' d' c' fis c'] | g16[ b d' b g b] fis16[ a d' a fis a] } \\ { b,4 b,8 a,4 a,8 | g,4 r8 r4 s8 } >> | g16[ b d' b g b] c'[ d' fis' d' c' d'] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
