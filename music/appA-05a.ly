\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 564\pt }
global = { \key d \major \time 4/4 \partial 32 }
upper = \absolute { a32 | fis'4~ fis'16.[ a32 g'16. a32] fis'16.[ a32 e'16. a32] d'16.[ a32 e'16. a32] | fis'4~ fis'16.[ a32 g'16. a32] fis'16.[ a32 e'16. a32] d'16.[ a32 e'16. a32] | fis'16.[ a32 g'16. a32] a'8 r \tuplet 3/2 { fis'16[ d' a] } \tuplet 3/2 { g'16[ e' a] } a'8 r }
lower = \absolute { r32 | r8 d,[ d cis] d[ g] fis[ cis] | r8 d,[ d cis] d[ g] fis[ cis] | d8[ e] fis r d[ e] fis r }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
