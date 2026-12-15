\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 315\pt }
global = { \key c \minor \omit Staff.TimeSignature }
upper = \absolute { <g' c'' es''>4 <as' d'' f''> <g' c'' es''>2 \bar "||" <es' g' c''>4 <f' as' b'> <es' g' c''>2 \bar "||" <c' g' c''>4 <d' as' b'> <es' g' c''>2 \bar "||" <d' g' b'>4 <d' f' b'> <c' es' c''>2 \bar "||"  }
lower = \absolute { c4 b, c2 | c4 d es2 | es4 f es2 | g4 as8[ g] c2 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
