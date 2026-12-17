\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 196\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { c''4 b' a' \bar "||" g' bes' a' } \\ { g'4 e' e' \bar "||" d' g' f' } >> \bar "||"  }
lower = \absolute { << { e'4 e' c' \bar "||" b c' c' } \\ { c4 gis, a, \bar "||" g e f } >> \bar "||"  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
