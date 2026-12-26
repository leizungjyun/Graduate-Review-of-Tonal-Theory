\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 533\pt }
global = { \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { \acciaccatura a'8 c''2 b'8([ c''] | d''[ e''] f''4 g''8.[) d''16(] | e''2.)->^\markup \italic "ten." | fis''4( dis''2) | f''!4( d''!2) }
lower = \absolute { \grace s8 <a c' f'>4 <a c' f'> <a c' f'> | <g c' f'> <g b f'> <g b f'> | <g b e'>4 <g b e'>4 <g b e'>4  | <fis ais e'>4 <fis ais dis'> <fis ais dis'> | <f! a! es'>4 <f a d'!> <f a d'> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
