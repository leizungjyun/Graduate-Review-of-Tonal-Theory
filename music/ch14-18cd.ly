\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 458\pt }
global = { \key c \minor \omit Staff.TimeSignature }
upper = \absolute { << { g'2 as'4 g' | f'4 g' as'2 | g'1 \bar "||" g'2 as'4 g' | as'4 g' fis'2 | g'1 } \\ { es'2 f'4 es' | f'4 es' d'2 | d'1 \bar "||" es'2 f'4 es' | f'4 es' c'2 | d'1 } >> \bar "||"  }
lower = \absolute { << { c'2 d'4 c' | c'4 c' c'2 | b!1 | c'2 d'4 c' | c'4 c' c'2 | b!1 } \\ { c2 b,!4 c | as,4 g, f,2 | g,1 | c2 b,!4 c | f,4 g, as,2 | g,1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #14 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
