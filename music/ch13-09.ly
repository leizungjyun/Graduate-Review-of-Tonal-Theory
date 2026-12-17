\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 315\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { c''2 c'' d'' b' c'' \bar "||" c'' c'' d'' b' c'' } \\ { g'2 as' a' g' g' \bar "||" g' as'~ as' g' g' } >> \bar "||"  }
lower = \absolute { << { e'2 es' f' f' e' e' es' f' f' e' } \\ { c2 as, f, g, c c as, f, g, c } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
