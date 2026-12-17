\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 450\pt }
global = { \key c \minor \time 3/8 \set Score.currentBarNumber = #51 }
upper = \absolute { << { b'8[ c'' d''] | es' as'4\trill | g'4 g''8 | c'''8[ c'''16 bes'' as'' g''] | f''8[ f' d''] | g''8[ g''16 f'' es'' d''] | es''4. } \\ { d'8[ g' f'] | es'16[ d'] c'4 | b4 d'8 | g'4 c'8 | as4. | d'4. | c'4. } >> \bar "||"  }
lower = \absolute { g8[ es d] | c16[ bes,] as,4 | g,8[ g f] | es[ es,] r | d8[ d, f,] | b[ b,] r | c4. }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
