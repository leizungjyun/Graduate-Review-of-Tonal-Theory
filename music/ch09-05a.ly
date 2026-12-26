\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 432\pt }
global = { \key as \major \time 3/8 \partial 8 }
upper = \absolute { es'8\p | << { es'8([ as') as'-!] | as'16([ g']) \slurDown g'16.([ f'32 g'16. es'32]) \slurNeutral | as'4^( bes'8) | des''16.^([\sf\> c''32) bes'8-!\!] \acciaccatura c''8 bes'32_([\p a' bes' c'']) } \\ { c'4. | <des' es'>4. | r8 es'[_\markup \italic "cresc." <bes es'>] | <c' es' as'>8[ <bes es' g'>] s } >> }
lower = \absolute { es8 | << { es8([ as) as-!] | as16([ g]) \slurDown g16.([ f32 g16. es32]) \slurNeutral | as4 es8 | es8[ es] r } \\ { as,4. | <bes, es>4. | r8 c[ g,] | as,[ es,] s } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
