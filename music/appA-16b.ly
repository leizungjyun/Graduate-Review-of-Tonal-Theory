\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 552\pt }
global = { \key g \major \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { << { g''4 s8 s4. } \\ { \stemDown b16[ d' g' d' \change Staff = "down" \stemUp b g] \change Staff = "up" s4. } >> | s2. | s4. s8 cis'''16[^\markup "L.H." d''' cis''' d'''] | b''8[ cis'''16 d''' cis''' d'''] a''8[ cis'''16 d''' cis''' d'''] }
lower = \absolute { s4. << { fis16[ a d' a fis a] | g16[ b d' b g b] fis[ c'! d' c' fis c'] | g16[ b d' b g b] fis16[ a d' a fis a] } \\ { r8 cis16[ d cis d] | b,8[ cis16 d cis d] a,8[ cis16 d cis d] | g,4 r8 r8 s4 } >> | g16[ b d' b g b] c'![ d' fis' d' c' d'] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
