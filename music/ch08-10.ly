\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 288\pt }
global = { \omit Staff.TimeSignature \cadenzaOn \key c \minor  }
upper = \absolute { << { es''4 d'' c'' bes' as' g' \bar "||" g' g' f' g' as' g' } \\ { g'4 g' es' es' f' d' es' d' c' es' f' d' } >> \bar "||"  }
lower = \absolute { << { c'4 g as bes c' b c' g as c' c' b! } \\ { c8*2[ bes, as,( g, f,) g,] c[ bes, as,( g, f,) g,] } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
