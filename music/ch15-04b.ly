\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 482\pt }
global = { \key d \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { << { g'1 | g''1 | d'''1 } \\ { b2(_\markup \center-column { \musicglyph "accidentals.natural" \musicglyph "scripts.trill" } \acciaccatura a8 b16[ c'! d' e'] fis'[ g' a' b']) |
cis''!2(_\trill \acciaccatura b'8 cis''16[ d'' e'' fis''] g''[ a'' b'' c'''!]) |
fis''2(_\trill \tuplet 10/8 { fis''16[ g'' fis'' e'' fis'' a'' fis'' d'' a' fis']) } } >> }
lower = \absolute { d,4.( a,8 d4. g,8) | d,4.( a,8 e4. a,8) | d,4.( a,8 fis4) r }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #17 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
