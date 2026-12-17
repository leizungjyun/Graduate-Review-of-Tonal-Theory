\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 457\pt }
global = { \time 3/4 }
upper = \absolute { a''4 f'' d'' | bes''2 a''4 | g'' f''4. g''8 | e''2 d''4 |
a''4 f'' d'' | e'' a'' a' | d''4. cis''8[ d'' e''] | cis''2. \bar ":|."  }
lower = \absolute { d'4 d2 | g2 f4 | cis d g, | a,2 d4 | d' d2 | c'4 c2 | bes4 bes,2 | a,2. }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
