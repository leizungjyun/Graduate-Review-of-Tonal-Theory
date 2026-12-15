\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 95\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { \stemUp <g' c'' e''>2 <g' d''> <g' c'' e''> \bar "||"  }
lower = \absolute { \stemDown c2 b, c }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
