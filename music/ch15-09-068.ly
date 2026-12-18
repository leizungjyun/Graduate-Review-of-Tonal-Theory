\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 520\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { \acciaccatura g''8 d'''8.([ bes''16]) g''8 r \acciaccatura e''!8 bes''8.([ g''16]) e''!8 r | \acciaccatura b'!8 f''!8.([ d''16]) b'!4 r8 b'[ b' b'] | c''16[ a'' f'' c''] a'[ f'' c'' a'] << { c''8([ bes'!) a'-! g'-!] } \\ { a'8([ g') f'-! e'!-!] } >> }
lower = \absolute { \grace { s8 } r8 bes,([ d g]) r c([ g bes]) | r8 d([ f as!]) f([ d f as]) | <c a!>2 c'4 c }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
