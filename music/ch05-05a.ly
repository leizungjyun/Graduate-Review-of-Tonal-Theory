\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 112\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { c''2 d'' es''? } \\ { g'2 g' g' } >> }
lower = \absolute { << { g2 g g } \\ { es?2 b,? c } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
