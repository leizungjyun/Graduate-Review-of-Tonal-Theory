\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 202\pt }
global = { \key d \major \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { d''4 cis'' b' c'' b' d'' cis'' d'' } \\ { fis'4 fis' d' d' d' e' e' fis' } >> \bar "||"  }
lower = \absolute { << { a4 fis fis fis g b a a } \\ { d4 ais, b, a, g, gis, a, d } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
