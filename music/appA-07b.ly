\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 543\pt }
global = { \key g \major \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { a'4. a'8 d''8.[ c''16] | b'4. a'8 g'4 \bar "||" b'4 g'8.[ a'16] b'8.[ c''16] | a'4 fis'8.[ d'16] a'8.[ fis'16] | g'4 e'8.[ fis'16] g'8.[ a'16] | << { fis'2. } \\ { s4 d'2 } >> }
lower = \absolute { << { g4 fis2 | g2. | r4 b d' | r a d' | b cis'2 | r4 s2 } \\ { d2. | r4 g,2 | g2. | fis | e | d4. e8 d8.[ c16] } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
