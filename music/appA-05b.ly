\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 583\pt }
global = { \key d \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { fis''4. a'8 fis' g'4. | g''4.^\mordent g'8 eis' fis'4. |
d'4. \acciaccatura fis'8 d'8 \acciaccatura cis'8 b4. \acciaccatura d'8 b8 |
\acciaccatura b8 a4. \acciaccatura fis'8 d'8 \acciaccatura cis'8 b[ \acciaccatura d'8 b] \acciaccatura b8 a[ a32 d' fis' a'] |
a4 \change Staff = "down" \stemUp g4\trill \acciaccatura g8 fis4 \change Staff = "up" r8.. }
lower = \absolute { r8 d,[ d, d,] r e,[ e, e,] | r a,,[ a,, a,,] r d,[ d, d,] | r fis,[ fis, fis,] r g,[ g, g,] |
r fis,[ fis, fis,] g, r fis, r | \stemDown r fis[ e a,] d[ a,] d, s16. }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
