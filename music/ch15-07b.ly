\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 511\pt }
global = { \key f \minor \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { as'2( \acciaccatura c''8 <g' bes'>4) | as'4 r g''8(\sf[ f'']) | as'2( \acciaccatura c''8 <g' bes'>4) | as'4 r \bar ":|.:" <as' c''>4\p( | <des'' fes''> <bes' des''>) r | <as' c''>4( <f' as'>) r | <es'' ges''>4( <c'' es''>) r | <des'' f''!>4( <bes' des''>) r | <f' bes'>2(\p \acciaccatura des''8 <a'! c''>4) | bes'4 r ges''8(\sf[ f'']) | bes'2(\pp \acciaccatura des''8 <a'! c''>4) }
lower = \absolute { <es c'>2 <es des'>4 | <as c'>4 r r | <es c'>2 <es des'>4 | <as c'>4 r r | r <g bes>( <bes des'>) | r <as c'>( <c' es'>) | r <a! c'>( <c' es'>) | r <bes des'>( <des' f'>) | <f des'>2 <f es'>4 | <bes des'>4 r r | <f des'>2 <f es'>4 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
