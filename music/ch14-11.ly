\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 343\pt }
global = { \key e \minor \time 4/4 }
upper = \absolute { << { ais'2 b' | bes' a' \bar "||" ais' b' | bes' a' } \\ { e'2 fis' | e' f'! \bar "||" e' e'4 dis' | e'2 c' } >> \bar "||"  }
lower = \absolute { << { e'2 dis' | c' c' | g g4 fis | g2 f! } \\ { c2 b, | c f! | c b, | c f! } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #16 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
