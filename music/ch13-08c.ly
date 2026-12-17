\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 226\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { \stemDown <g' c'' e''>2 <g' bes' es''> | <as' c'' es''> <as'! c'' d''> | \stemUp <g' b'? d''> <e' g' c''> \bar "||"  }
lower = \absolute { c2 es | as f | g c }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
