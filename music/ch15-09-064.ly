\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 556\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature \partial 4 }
upper = \absolute { \bar ".|:" \acciaccatura d''8 c''8([ bes'16 a']) | g'8([ f']) f'4~ f'8 f''([ g'' a'']) | \acciaccatura e''!8 bes''8.([ g''16]) e''!4 r \acciaccatura c''8 bes'8([ a'16 g']) | f'8([ e'!]) e'4~ e'8 g''([ a'' bes'']) | \acciaccatura fis''8 c'''8.([ a''16]) fis''4 r8 a''([ bes'' c''']) }
lower = \absolute { \bar ".|:" \grace { s8 } r4 | r8 f,([ a, c]) a,([ f, a, c]) | r8 g([ bes e'!]) bes([ g bes e']) | r8 g,([ bes, e!]) bes,([ g, bes, e]) | r8 a([ c' es'!]) c'([ a c' es']) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
