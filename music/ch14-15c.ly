\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 233\pt }
global = { \key a \major \omit Staff.TimeSignature }
upper = \absolute { << { cis''4 c''! bes' bes' | a' gis' a'2 } \\ { a'4 a' f'! f' | e' e' e'2 } >> \bar "||"  }
lower = \absolute { << { e'4 es' d' d' | cis' b cis'2 } \\ { a4 f! bes d | e2 a } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #16 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
