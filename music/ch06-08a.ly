\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 345\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { <f' a' c''>2 <d' g' b'> \bar "||" <a' c'' f''>2 <g' b' d''> \bar "||" <f' a' d''>2 <d' g' b'> \bar "||" <f' a' d''>2 <d' g' b'> \bar "||"  }
lower = \absolute { f2 g f g d g f g }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
