\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 515\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { \acciaccatura g'8 f'4.( es'16[ d']) c'8([ bes c' d']) | f'8( es'4 c'8) es'8( d'4 bes8) | a16([ bes b! c'] cis'[ d' es' e'!]) f'4 r }
lower = \absolute { \grace { s8 } r8 d,([ f, bes,]) d4 r | c4( a,) bes,( g,) | f,4 r f16([ g es f] d[ es c d]) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
