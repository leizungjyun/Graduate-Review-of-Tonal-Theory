\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 464\pt }
global = { \key c \minor \time 4/4 \partial 4 }
upper = \absolute { << { es'4 | d' e'! f' fis' | g'1 \bar "||" g'2 as'4 g' | as'4 g' f'2 | g'1 } \\ { c'4 | d' c' c' c' | b!1 \bar "||" es'2 f'4 es' | f'4 es' f'2 | d'1 } >> \bar "||"  }
lower = \absolute { << { g4 | g g f c | d1 | c'2 d'4 c' | c'4 c' c'2 | b!1 } \\ { c4 | b,! bes, a,! as, | g,1 | c2 b,!4 c | f,4 g, as,2 | g,1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #14 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
