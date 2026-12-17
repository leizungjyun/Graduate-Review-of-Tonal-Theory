\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 452\pt }
global = { \omit Staff.TimeSignature \cadenzaOn \key g \major }
upper = \absolute { << { b'4 c'' a' b' g' a' fis' g' \bar "||" b' c'' ais' b' gis' a'! fis' g'! } \\ { g'4 g' fis' fis' e' e' d' d' \bar "||" g' g' fis' fis' e' e' d' d' } >> \bar "||"  }
lower = \absolute { << { d'4 e' c' d' b c' a b \bar "||" d' e'~ e' d'~ d' c'~ c' b } \\ { g,4 c fis, b, e, a, d, g, \bar "||" g, c fis, b, e, a, d, g, } >> \bar "||"  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
