\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 545\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { bes8([ g']) <bes g'>4(~ <bes g'>8 f') a'([ bes']) | bes'8( c'4 d'8) bes'8( c'4 d'8) | f'4 es'8.([\trill d'32 es']) d'8-![ d'( es' f']) | \acciaccatura fis'8 g'4.( f'!16[ es']) d'8([ c' d' es']) }
lower = \absolute { r4 <es, es>2( d4) | <e! g>4( f) <e g>( f) | g4( a) bes r | r8 es,([ g, c]) es4 r }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
