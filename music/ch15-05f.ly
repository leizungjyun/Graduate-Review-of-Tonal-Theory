\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 478\pt }
global = { \time 3/8 \key g \minor \omit Staff.TimeSignature }
upper = \absolute { g''8\mf^\markup \center-column { \musicglyph "scripts.prall" \tiny \concat { "(" \musicglyph "accidentals.sharp" ")" } } r r | a''8\prall r r | bes''8\prall r r | fis''8^\markup \center-column { \musicglyph "scripts.prall" \tiny \concat { "(" \musicglyph "accidentals.natural" ")" } } r r | <bes' g''>8 r r | <fis' es''!>8 r r | d''8[ <g' bes'> <fis' a'>] | g'4^\markup \italic { "Da Capo (al" \musicglyph "scripts.ufermata" ")" }\bar ":|." }
lower = \absolute { \clef treble r8 bes'[( g']) | r8 fis'[( d']) | r8 g'[( g]) | r8 a'[( a]) \clef bass | r8 <a c'>[ <a c'>] | r8 <c a>[ <c a>] | bes,8[ d d,] | g,8([ g,,]) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #16 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
