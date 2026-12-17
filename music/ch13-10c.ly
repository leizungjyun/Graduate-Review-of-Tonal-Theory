\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 76\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { c''2 c'' } \\ { es'2 e' } >>\bar "|." }
lower = \absolute { << { as2 g } \\ { as,2 c } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
