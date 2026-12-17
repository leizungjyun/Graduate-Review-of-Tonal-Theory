\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 389\pt }
global = { \key a \major }
upper = \absolute { << { cis''4 d'' cis'' cis'' | d'' cis'' b' ais' | b' a'? a' gis' | a'1 } \\ { a'4 b' a' g' fis' e' fis' g' fis' fis' e' e' e'1 } >> \bar "|." }
lower = \absolute { << { e'4 f' e' e' d' ais b cis' b c' cis' b cis'1 } \\ { a,4 gis, a, ais, b, cis d e d dis e e, a,1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
