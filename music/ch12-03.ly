\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 401\pt }
global = { \time 4/4 }
upper = \absolute { << { e''4 d'' c''2 | b'4 a' g'2 \bar "||" \key c \minor es''4 d'' c'' as' | g' f' es'2 } \\ { c''4 b' a'2 g'4 fis' d'2 c''4 bes' as' es' es' d' bes2 } >> \bar "||"  }
lower = \absolute { << { g'4 g' e'2 | d'4 d' b2 \bar "||" \key c \minor g'4 g' es' c' | bes4 bes g2 } \\ { c4 g, a,2 d4 d, g,2 c4 g, as,2 bes,2 es2 } >> \bar "||"  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
