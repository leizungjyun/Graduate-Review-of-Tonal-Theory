\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 531\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { c''!4.( a'8) bes'16([ f'' e''! f''] \acciaccatura g''8 f''8[ es''!16 d'']) | c''8 c''4( a'8) bes'16([ f'' e''! f''] \acciaccatura g''8 f''8[ es''!16 d'']) | d''8([ c'']) r c'' c''([ bes']) r bes' }
lower = \absolute { \clef treble es'8([ f' es' f'] d'[ f' d' f']) | es'8([ f' es' f'] d'[ f' d' f']) | es'8([ g' es' g']) e'!([ g' e' g']) \clef bass  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
