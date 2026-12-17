\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 413\pt }
global = { \key es \major \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { r4 r bes-. | bes(^\markup \italic "cresc." g) <es' g'>-. | <es' g'>( <bes es'>) <g' bes'>-.\f | bes'2 bes'4-. | bes' r <g' bes'>-. | <as' c''> r <f' d''>-. | <es' es''>-. <as' c'' as''>-.\pp <f' d'' f''>-. | <g' es'' g''>-. r\bar "|." }
lower = \absolute { es4(_\markup \italic "cresc." bes,) g-. | g( es) bes-. | bes( g) es'-. | es'( bes) g' | es' bes8 g es4-. | bes, r bes,-. | es-. <bes, bes>-. q-. | <es bes es'>-. r }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
