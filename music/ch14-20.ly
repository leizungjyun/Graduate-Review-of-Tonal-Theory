\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 383\pt }
global = { \key c \minor \numericTimeSignature \time 4/4 \cadenzaOn }
upper = \absolute { << { g'4 \bar "|" fis' g' as'2 \bar "|" g'2. \bar "||" fis'!2 g'1 \bar "||" as'2 g'1 } \\ { es'4 \bar "|" es' es' es'2 \bar "|" d'2. \bar "||" c'2 c' b! \bar "||" c'2 c' b! } >> \bar "||"  }
lower = \absolute { << { c'4 c' c' c'2 b!2. es2 es d es es d } \\ { c4 as, g, fis,2 g,2. as,2 g,1 fis,!2 g,1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
