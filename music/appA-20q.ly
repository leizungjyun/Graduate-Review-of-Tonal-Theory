\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 557\pt }
global = { \time 6/8 \omit Staff.TimeSignature\key c \minor  }
upper = \absolute { << { <es'' es'''>4.^( <des'' des'''>4. | c'''8[ as'' f'']) } \\ { s2. | c''4. } >> <g' es''!>8([ <as' f''> <f' d''>] | <g' es''>4) r8 g''16([ es'' bes'8)-. bes'-.] | <bes' bes''>4. f''16([ d'' bes'8)-. bes'-.] }
lower = \absolute { g16([ bes es' bes es' bes]) g([ bes e'! bes e' bes]) | <as f'>4 r8 bes4( bes,8 | es16[ g bes g bes g] bes4) r8 | f16([ as bes as bes as] bes4) r8 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
