\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 548\pt }
global = { \key g \major \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { g''4. fis''8 e''4 | fis''8.[ e''16] fis''8.[ g''16] a''4 | g''8.[ fis''16] e''8.[ d''16] c''8.[ b'16] | e''8.[ d''16] c''8.[ b'16] a'8.[ g'16] | fis'8.[ g'16] a'8.[ b'16] c''8.[ d''16] | b'4. a'8 g'4 \bar "||"  }
lower = \absolute { << { d'4 e' cis' | d'2 r4 | r d g | r e g | s2. | g2. } \\ { e2. | r4 d c | b,2. | c | d4 d, d | r r g, } >> \bar "||"  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
