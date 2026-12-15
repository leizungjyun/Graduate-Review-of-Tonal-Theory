\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 182\pt }
global = { \key bes \major \once \omit Staff.TimeSignature }
upper = \absolute { << { d''4 es'' d''2 \bar "||" \time 2/4 d''8.[ es''16] d''8[ d''] | es''4 d'' } \\ { f'4 g' f'2 f'8.[ g'16] f'8[ f'] g'4 f' } >> }
lower = \absolute { << { bes1 } \\ { bes,4 es bes,2 } >> bes4 bes, es bes, }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
