\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 563\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { f'16-![ f''( g'' f'']) es''([ d'' c'' bes']) \afterGrace 15/16 c''2\trill { bes'16[ c''] } | bes'8 bes16([ d'] c'[ es' d' f']) es'8-! bes16([ d'] c'[ es' d' f']) | es'8-! bes16([ d'] c'[ es' d' f']) es'16([ g' f' as'!] g'[ bes' a'! c'']) }
lower = \absolute { r4 << { bes2 a4 } \\ { d4 es f } >> | << { bes8 r a([ as!]) g r a!([ as!]) } \\ { bes,8 s8 r4 bes,8 s8 r4 } >> | << { g8 r a!([ as!]) } \\ { bes,8 s8 r4 } >> g8[ d es c] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
