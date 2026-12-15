\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 262\pt }
global = { \key d \major \time 3/4 \partial 4 }
upper = \absolute { a8.[\f a16] | d'4. a8[ d'8. e'16] | fis'4. d'8[ fis'8. gis'16] |
 a'4 <a' cis'' e''> <a' d'' fis''> | <a' cis'' e''> }
lower = \absolute { a,8.[ a,16] | <d, d>4. a,8[ <d, d>8. <e, e>16] | <fis, fis>4. d8[ <fis, fis>8. <gis, gis>16] |  <a, a>4 <a, a> <a, a> | a a, }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
