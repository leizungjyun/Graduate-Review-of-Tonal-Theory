\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 344\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { \stemUp g'4 a' f' g' e' f' d' e' \bar "||" c'' a' b' g' a' f' g' e' \bar "||"  }
lower = \absolute { \stemDown c4 f b, e a, d g, c \bar "||" \stemDown c4 f b, e a, d g, c }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
