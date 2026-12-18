\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 542\pt }
global = { \key g \major \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { g'4 b'8.[ g'16] d''8.[ b'16] | e''8.[ e'16] c''8.[ g'16] e''8.[ c''16] | a'4 fis''8.[ d''16] a''8.[ fis''16] | g''2.^\mordent \bar "||" g''4. a''8 b''4 | a''8.[ g''16] fis''8.[ e''16] d''4 }
lower = \absolute { << { r4 d g | r e g | r a fis | g2 g4 | r b d' | r a d' } \\ { b,2. | c | d | r4 g,2 | g2. | fis } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
