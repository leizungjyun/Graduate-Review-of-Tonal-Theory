\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 481\pt }
global = { \time 3/8 \key g \minor \omit Staff.TimeSignature\partial 8 }
upper = \absolute { \bar ".|:" r8 | d''8\p^\markup \center-column { \musicglyph "scripts.prall" \tiny \concat { "(" \musicglyph "accidentals.sharp" ")" } } r r | es''8\prall r r | fis''8^\markup \center-column { \musicglyph "scripts.prall" \tiny \concat { "(" \musicglyph "accidentals.natural" ")" } } r r | g''8^\markup \center-column { \musicglyph "scripts.prall" \tiny \concat { "(" \musicglyph "accidentals.sharp" ")" } } r r | <cis'' bes''>8\mf r r | <d'' a''>8 r r | <e''! g''>8[ <d'' f''> <cis'' e''>] | d''8\p r\bar ":|." }
lower = \absolute { r8 \clef treble | r8 bes'[( g']) | r8 c''[( c']) | r8 f''[( es'']) | r8 bes'[( g']) \clef bass | r8 <g e'!>[ <g e'>] | r8 <f! d'>[ <f d'>] | g8[ a a,] | d8([ d,]) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
