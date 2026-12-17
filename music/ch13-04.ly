\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 266\pt }
global = { \time 4/4 }
upper = \absolute { << { e''4 d'' d'' c'' \bar "||" e'' f'' f'' e'' \bar "||" c'' c'' b' c'' } \\ { g'4 as' g' g' \bar "||" g' as' g' g' \bar "||" g' f' f' e' } >> \bar "||"  }
lower = \absolute { << { c'4 c' b c' c' d' d' c' c' as as g } \\ { c4 f f e c c b, c e f d c } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
