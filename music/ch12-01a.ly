\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 422\pt }
global = { \key e \minor \time 2/4 \partial 8 }
upper = \absolute { g'8 | g'8.[ a'16] b'8[ e''] | dis''[ fis''] r b' | e''[ e''] fis''[ fis''] | a''[ g''] fis''[ fis''] }
lower = \absolute { r8 | e16[ b g b] e[ b g b] | fis16[ b a b] fis[ b a b] | e[ b g b] dis[ b fis b] | e[ b g b] b,[ b dis b] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #10 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
