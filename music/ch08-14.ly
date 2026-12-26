\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 395\pt }
global = { \key es \major \time 9/8 }
upper = \absolute { \mergeDifferentlyDottedOn << { bes'4. r4. r8 g'8[ es''8] | \slashedGrace es''8 d''4. r4. r8 f'8[ g'] | as'8[ c' es'] d'[ f' bes'] bes[ f' as'] | \slashedGrace as'8 g'4. r4. } \\ { g'4. r4. r8 g'4 | f'4. r4. s4. | s4. d'4. bes | <bes es'>4. r4. } >> }
lower = \absolute { r8 es' d' es'[ bes g] es r r | r8 bes a bes[ f d] bes, r r | f r r bes r r bes, r r | r es[ d] es[ bes, g,] \stemDown es, }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
