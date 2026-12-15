\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 337\pt }
global = { \time 3/4 }
upper = \absolute { << { e''4 c'' a' \bar "||" e''8[ d''] c''[ b'] a'4 \bar "||" \partial 8 g''8 | f''8[ e''] d''[ c''] b'[ a'] } \\ { g'4 g' f' g' g' f' s8 g'4 g' f' } >> \bar "||"  }
lower = \absolute { << { c'4 c' c' c' c' c' s8 c'4 c' c' } \\ { c4 e f c e f s8 c4 e f } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #14 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
