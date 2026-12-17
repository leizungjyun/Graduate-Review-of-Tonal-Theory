\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 450\pt }
global = { \time 3/8 \key g \minor  }
upper = \absolute { g'16[ d' g' bes' a' c''] | bes'8[ g' fis'] | g'16[ d' g' bes' a' c''] |
bes'[ g' bes' d'' c'' es''] | d''[ g' d'' g'' fis'' g''] | c''[ es'' d'' c'' bes' a'] }
lower = \absolute { g,4 r8 | g16[ d g bes a c'] | bes8[ g fis] | g[ g, a,] | bes,[ bes g] | a[ fis d] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
