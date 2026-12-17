\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 456\pt }
global = { \key es \major \time 3/4 \partial 4 }
upper = \absolute { <g bes>4\p | <g bes>2.->\sf~ | q2 <bes es'>4-. | <bes es'>2 <es' g'>4-. | <es' g'>2 <g' bes'>4-. | <g' bes'>2 <es' g'>4 | <bes es'>2 <es' g'>4-. | <d' f'>4 <es'' g''>-.\pp q-. | <d'' f''>-. r r }
lower = \absolute { es4 | es2.->~ | es2 g4-. | g2 bes4-. | bes2 es'4-. | es'2 bes4 | f4( bes8 f) es4-. | bes,4 <es bes>-. q-. | <bes, bes>-. r es-. }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
