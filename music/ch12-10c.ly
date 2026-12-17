\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 453\pt }
global = { \key f \major \time 2/4 \omit Staff.TimeSignature\partial 8 }
upper = \absolute { \bar ".|:" c''8(\p | bes''8-.)[ bes''-.] bes''-.[ d'''16( bes''] |
a''4) r8 c'''(\mf | e''-.)[ e''-.] e''-.[ g''16( e''] | f''4) r8 c''\p }
lower = \absolute { \clef treble r8 \clef bass | \repeat unfold 2 { e16[ c' e c'] } | \repeat unfold 2 { f16[ c' f c'] } | \repeat unfold 2 { e16[ c' e c'] } | \repeat unfold 2 { f16[ c' f c'] } }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #10 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
