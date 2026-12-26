\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 460\pt }
global = { \key des \major \time 12/8 \omit Staff.TimeSignature }
upper = \absolute { <bes bes'>4^(  <c' c''>2-> <des' des''>4\< <es' es''>2->) s1*0\! |
<f' f''>8([ <ges' ges''>] <bes' bes''>4 <as' as''> <f' f''>2.) |
<f' f''>2.^\markup \italic "poco rallentando" <e'! e''!> }
lower = \absolute { des,8([ as, c f c as,)] des,8([ as, c f c as,)] | des,8([ as, es as c as,)] des,8([ as, des as des as,)] | des,8([ as, des as des as,)] cis,8([ a,! cis g! cis a,)] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #17 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
