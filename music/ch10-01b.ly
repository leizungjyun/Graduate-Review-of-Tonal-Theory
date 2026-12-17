\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 450\pt }
global = { \key c \minor \time 3/8 \set Score.currentBarNumber = #51 \omit Staff.TimeSignature }
upper = \absolute { << { b'8[ c'' d''] | es' as'4\trill | g'4 g''8 | c'''8[ c'''16 bes'' as'' g''] | as''8[ f' f''] | bes''8[ bes''16 as'' g'' f''] | g''8[ es' es''] } \\ { d'8[ g' f'] | es'16[ d'] c'4 | b4 d'8 | g'4 c'8 | c'4 as'8 | f'4 bes8 | bes4 g'8 } >> }
lower = \absolute { g8[ es d] | c16[ bes,] as,4 | g,8[ g f] | es[ es,] r | f8[ f,] r | d[ d,] r | es[ es,] r }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
