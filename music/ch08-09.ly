\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 290\pt }
global = { \omit Staff.TimeSignature \cadenzaOn \key c \minor  }
upper = \absolute { << { g'4 g' f' g' \bar "||" \key c \major e'' d'' c'' b'! \bar "||" \key c \minor es'' d'' c'' c'' b' } \\ { es'4 d' c' d' g' g' a' f' g' g' as' f' g' } >> \bar "||"  }
lower = \absolute { << { g4 bes c' b \key c \major c' d' e' d' \key c \minor c' d' es' f' d' } \\ { c4 bes, as, g, c b, a, g, c bes, as, as, g, } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
