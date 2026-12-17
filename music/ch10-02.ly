\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 330\pt }
global = {  }
upper = \absolute { <g' c'' e''>4 <a' c'' f''> <f' b' d''> <g' b' e''> | <e' a' c''> <f' a' d''> <d' g' b'> <e' g' c''> \bar "||" <g' c'' e''>4 <a' c'' f''> <f' b' d''> <g' b' e''> | <e' a' c''> <f' a' d''> <d' g' b'> <e' g' c''> \bar "||"  }
lower = \absolute { c'4 f b e | a d g c | c'4 f b e | a d g c }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
