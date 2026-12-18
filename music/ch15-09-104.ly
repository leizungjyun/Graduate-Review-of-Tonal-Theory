\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 515\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { c'8([ bes]) bes4~ bes8[ bes'( bes' c'']) | bes'8([ a']) as'!4~ as'8[ as' as' as'] | as''!16[ bes'' g'' as''] f''[ g'' es'' f''] d''[ es'' c'' d''] bes'[ c'' as' bes'] }
lower = \absolute { r8 bes,([ d f]) d([ bes, d f]) | r8 bes,([ d f]) d([ bes, d f]) | r8 bes,([ d f]) as!([ f d bes,]) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
