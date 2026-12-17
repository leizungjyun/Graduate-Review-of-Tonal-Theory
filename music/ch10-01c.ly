\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 254\pt }
global = { \key c \minor \omit Staff.TimeSignature\time 3/8 }
upper = \absolute { << { as''8[ as''16 g'' f'' es''] | f''8[ f' d''] | g''8[ g''16 f'' es'' d''] | es''4. } \\ { es'4. | as4. | d'4. | c'4. } >>\bar "|." }
lower = \absolute { c8[ c,] r | d8[ d, f,] | b[ b,] r | c4. }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
