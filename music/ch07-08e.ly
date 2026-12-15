\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 240\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { <c'' e'' g''>2 <a' d'' f''> | <g' b' d''> <e' g' c''> \bar "||" <c'' e'' g''>2 <a' d'' f''> | <g' c'' e''> <g' b' d''> | <e' g' c''>1 \bar "||"  }
lower = \absolute { c2 f g c c f g g, c1 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
