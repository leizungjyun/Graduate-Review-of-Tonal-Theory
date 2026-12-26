\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 515\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { a'16[ bes' a' f'] bes'[ c'' bes' f'] c''[ d'' c'' f'] d''[ es'' d'' f'] | es''8-![ es''-!] r c''-! es''([ d'') c''-! bes'-!] | a'16[ f' e''! f''] bes'[ f' e'' f''] c''[ f' e'' f''] d''[ f' e'' f''] }
lower = \absolute { f4( g a bes) | c'8([ f' a f'] bes[ f' g f']) | f4( g a bes) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
