\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 549\pt }
global = { \key c \minor \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { r4_\markup \italic "leggiermente" r <c'' es''>8\p r | <b'! d''>8 r r4 <g' d''>8 r | <g' des''! e''!>8 r r4 <g' des''!>8 r | <a'! c''>8 r r4 <f' c''>8 r }
lower = \absolute { c16[\p es g c'] es'[ g' g' g'] g'[ g' g' g'] |
g'16[ d' b! g] d[ b,! b, b,] b,[ b, b, b,] |
bes,!16[ des! e! g] bes[ des'! e'! e'] e'[ e' e' e'] | f'16[ c' a! f] c[ a,! a, a,] a,[ a, a, a,] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
