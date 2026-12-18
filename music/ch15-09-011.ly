\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 515\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { c'8([ bes]) bes4~ bes8[ bes'( a' g']) | f'4( e'!~ e'16)[ g' f' a'] g'[ bes' a' c''] | bes'16[ g' e''! c''] g''[ e'' bes'' a''] bes''[ a'' g'' f''] e''[ d'' c'' bes'] }
lower = \absolute { r8 bes,([ d f]) d([ bes, d g]) | r8 c([ g bes]) g([ c g bes]) | r8 e!([ g c']) g([ e g c']) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
