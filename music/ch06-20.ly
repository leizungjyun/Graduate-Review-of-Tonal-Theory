\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 415\pt }
global = { \key c \minor \time 3/4 }
upper = \absolute { << { c''4~ c''8[ b'] c''4 | b'2 d''4~ | d''2 c''4 | d''2 es''4~ | es'' d'' b' | c''2. } \\ { g'4 f' g' | g'2 b'4 | g'2. | g'2 c''4 | as'2 g'4 | g'2. } >> \bar "||"  }
lower = \absolute { << { es'4 d' c' | d'2 f'4 | es'2. | g'2 g'4 | f'2.~ | f'2 e'4 } \\ { c4 d es | g2. | c2.~ | c4 b, c | f,2 g,4 | c2. } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #16 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
