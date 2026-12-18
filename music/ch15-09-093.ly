\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 566\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { d''8[ c'' d'' es''] e''![ f''] \acciaccatura g''8 f''8([ es''!16 d'']) | \slurUp \tieUp \stemUp c''8([ bes']) bes'4~ bes'8[ d''( g'' d'']) | \slurUp \tieUp \stemUp f''4( es''~ es''8)[ f''16( g''] f''[ es'' d'' c'']) | \slurUp \tieUp \stemUp bes'4( a'~ a'8)[ a'( bes' c'']) }
lower = \absolute { R1 | \slurDown \stemDown r8 bes([ \change Staff = "up" d' f']) d'([ \change Staff = "down" bes \change Staff = "up" d' g']) \change Staff = "down"  \stemNeutral  | \slurDown \stemDown r8 c'([ \change Staff = "up" es' g']) es'([ \change Staff = "down" c' \change Staff = "up" es' g']) \change Staff = "down"  \stemNeutral  | \slurDown \stemDown r8 f([ c' \change Staff = "up" es']) \change Staff = "down" c'([ f c' \change Staff = "up" es']) \change Staff = "down"  \stemNeutral  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
