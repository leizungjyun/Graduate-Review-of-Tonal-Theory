\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 552\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { as'!8([ g']) g'4~ g'8[ g''( g'' f'']) | f''8([ e''!]) e''4~ e''8[ des'''! des'''( e'']) | g''8([ f'']) f''4(~ f''8) fis''([ g'' es''!]) | cis''8([ d''!]) d''4 r8 f''! \acciaccatura g''8 f''8([ es''16 d'']) }
lower = \absolute { r8 b,!([ d f]) g([ f d b,]) \clef treble  | r8 bes!([ des'! e'!]) g'4 r | r8 a!([ c' f']) a'!4 r | r8 bes([ d'! f']) bes'4 r }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
