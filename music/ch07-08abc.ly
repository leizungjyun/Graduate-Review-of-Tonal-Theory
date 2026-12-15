\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 351\pt }
global = { \numericTimeSignature \time 4/4 }
upper = \absolute {
 <g' c'' e''>2 <e' g'~ c''> | <d' g' b'>1 | <e' g' c''>1 \bar "||"
 <g' c'' e''>2 << { c''2~ | c''2 b' } \\ { <e' g'~>2 <d' g'>1 } >> | <e' g' c''>1 \bar "||"
 <g' c'' e''>2 << { c''2~ | c''2 b' } \\ { <e' g'>2~ <e' g'>2 <d' g'> } >> | <e' g' c''>1 \bar "||" }
lower = \absolute { \repeat unfold 3 { c2 e | g g, | c1 } }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #10 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
