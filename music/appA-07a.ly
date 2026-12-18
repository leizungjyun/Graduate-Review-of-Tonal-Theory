\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 506\pt }
global = { \key g \major \time 3/4  }
upper = \absolute { g'4.\p a'8 b'8.[ g'16] | d''4. d''8 e''8.[ fis''16] | g''4. e''8 a''8.[ g''16] | fis''4. e''8 d''4 | g''4. d''8 e''[ f''!] | e''4. d''8 c''8.[ b'16] }
lower = \absolute { << { r4 b d' | r4 a d'~ | d' e' cis' | d'2. | r4 d g | r e g } \\ { g2. | fis | e | r4 d4. c8 | b,2. | c } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
