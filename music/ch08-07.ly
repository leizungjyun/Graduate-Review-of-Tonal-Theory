\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 280\pt }
global = { \omit Staff.TimeSignature \cadenzaOn \key g \major }
upper = \absolute { << { a'2 g' \bar "||" a' g' s1 fis'2 g' \bar "||" \key g \minor a' g' s1 fis'2 g' } \\ { fis'2 e' fis' g' s1 d'2 b fis' g' s1 d'2 bes } >> \bar "||"  }
lower = \absolute { << { d'2 b d' b s1 a2 g \key g \minor d' bes s1 a2 g } \\ { d2 e d e s1 d2 e d es s1 d2 es } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
