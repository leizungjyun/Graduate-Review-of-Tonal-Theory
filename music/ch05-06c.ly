\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 224\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { \stemUp <g' c'' e''>2 <g' d'' g''> <g' c'' e''> s2 <e' g' c''> <d' g' d''> <e' g' c''> \bar "||"  }
lower = \absolute { \stemDown c2 b, c s2 c b, c }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
