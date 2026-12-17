\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 455\pt }
global = { \key as \major \time 3/8 \omit Staff.TimeSignature }
upper = \absolute { <as'! des''>4( <as' c''>8 | <as' bes' f''>8[ <g' bes'> <as' es''>]) | << { <f' as'>8([\p <fes' bes' des''>_\markup \italic "cresc." <es' as' c''>] | <fis' a'>8[\p <g' bes'>16]) r16 es'16.[ es'32] | es'16([ as') as'-! as'-! as'-! as'-!] | as'16([ g']) \slurDown g'16.([ f'32 g'16. es'32]) \slurNeutral } \\ { s4. es'4 s8 | c'4. | <des' es'>4. } >> }
lower = \absolute { f8([ f' es'] | d'8[ des' c']) | f8([ g as]) | << { s4 es16.[ es32] | es16([ as) as-! as-! as-! as-!] | as16([ g]) \slurDown g16.([ f32 g16. es32]) \slurNeutral } \\ { es4 r8 | as,4. | <bes, es>4. } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #16 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
