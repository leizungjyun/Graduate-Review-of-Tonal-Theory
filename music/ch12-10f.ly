\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 456\pt }
global = { \key f \major \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { f''16([ c'' f'' c''] a''[ f'' a'' f''] | c'''4) bes''16([ a'' g'' f''] | g''16[ a'' bes'' g''] f''[ e'' d'' c''] | f''4--) r8 \bar ":|." }
lower = \absolute { \clef treble <f' a'>4-- r | <f' a'>8-.[ <f' a'>-. <f' a'>-. <f' a'>-.] | <bes g'>4-- <c' g'>-- \clef bass | <f f'>4 r8 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #10 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
