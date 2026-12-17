\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 296\pt }
global = { \omit Staff.TimeSignature \cadenzaOn \key d \major }
upper = \absolute { << { d''4 d'' d'' cis'' d'' \bar "||" d'' cis'' b' c'' b' d'' cis'' d'' } \\ { fis'4 fis' g' e' fis' fis' e' d' d' d' e' e' fis' } >> \bar "||"  }
lower = \absolute { << { a4 b b a a a ais fis fis g gis a a } \\ { d4 b, g, a, d d fis, b, d, g, e, a, d } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
