\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 451\pt }
global = { \key f \major \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { <g'' bes''>4( <f'' a''>8-.)[ c''-.] | f''16([ c'' f'' c''] a''[ f'' a'' f''] | c'''4) bes''16([ a'' g'' f''] | g''16[ a'' bes'' g''] f''[ e'' d'' c''] | f''4--) r8 \bar ":|." }
lower = \absolute { \clef treble f'8([ c'-.)] f-. r | <f' a'>4-- r | <f' a'>8-.[ <f' a'>-. <f' a'>-. <f' a'>-.] | <c' g'>4-- <c' g'>-- | f'4-- r8 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #10 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
