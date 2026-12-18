\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 594\pt }
global = { \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { g'4 r8 \acciaccatura a''8 g''16([ fis'' g''8)-. g''-.] | g''4( a'8) \acciaccatura a''8 g''16([ fis'' g''8)-. g''-.] | g''4( b'8) \acciaccatura a''8 g''16([ fis'' g''8)-. g''-.] | g''8([ e'' c'']) b'16([ c'' d''8) c''] | b'4 <c'' e''>8( <b' d''>4)-! <c'' e''>8 }
lower = \absolute { g8([ b d']) g([ b d']) | g[ c' e'] g[ c' e'] | g[ d' f'!] g[ d' f'] | g[ c' e'] g[ a fis'] | g-. g'-. r r fis'-. r }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
