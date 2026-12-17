\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 480\pt }
global = { \time 4/4 }
upper = \absolute { \stemUp <e' g' c''>2 <es' as' c''> | <f' as' c''> <f' g' b'> | <e' g' c''>1 \bar "||"
<e' g' c''>2 <es' as' c''> | <f' as' d''> <f' g' b'> | <e' g' c''>1 \bar "||"
<g' c'' e''>2 <f' b' d''> | << { \once \override NoteColumn.force-hshift = #-1.1 c''2 } \\ { \stemUp <es' c''>2 } >> <d' as' c''> | <e' g' c''> <d' g' b'> | <e' g' c''>1 \bar "||"  }
lower = \absolute { \stemDown c2 as, | f, g, | c1 | c2 as, | f, g, | c1 | c2 g, | as, f, | g,1 | c }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
