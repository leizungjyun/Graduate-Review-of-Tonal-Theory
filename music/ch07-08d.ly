\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 240\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { <g' c'' e''>2 <f' a' d''> | <d' g' b'> <e' g' c''> \bar "||" <g' c'' e''>2 <f' a' d''> | <e' g' c''> <d' g' b'> | <e' g' c''>1 \bar "||"  }
lower = \absolute { c2 f g c c f g g, c1 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
