\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 502\pt }
global = { \time 6/8 \omit Staff.TimeSignature\key c \minor  }
upper = \absolute { as''16([ g'' f'' es'' d'' c''] bes'[ as' g' f' es' d']) | d'8[ c' <f' as'>]~ <f' as'>([ <es' g'> <d' f'>]) | es'4 r8 g''16([ es'' bes'8)-. bes'-.] | <bes' bes''>4. f''16([ d'' bes'8)-. bes'-.] }
lower = \absolute { <g, bes, es g>2. | as,4.( bes,) | es16([ g bes g bes g] bes4) r8 | f16([ as bes as bes as] bes4) r8 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
