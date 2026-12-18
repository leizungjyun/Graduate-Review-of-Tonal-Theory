\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 484\pt }
global = { \key g \major \time 6/8 \partial 8 }
upper = \absolute { d''8 | b'4 b'8 a'4 a'8 | g'4 g'8 r r d'' | d''4 g'8 e''4 e''8 | a'4. r8 r a' | b'4 b'8 \acciaccatura d''8 c''8[ b' c''] | d''4. e''4 e''8 }
lower = \absolute { r8 | g8[ b d'] d[ fis c'] | g[ b d'] b[ g d] | b,[ d g] c[ e a] | d[ fis a] d[ fis a] | g[ b d'] g[ a c'] | g[ b d'] c[ e a] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
