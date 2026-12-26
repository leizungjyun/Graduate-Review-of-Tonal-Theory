\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 211\pt }
global = { \key a \major \time 3/4 }
upper = \absolute { \bar ".|:" << { cis''4.\p d''8 e''4 | \acciaccatura e''8 d''4 cis'' b' | a'4. } \\ { a'8[ e' a' b' cis'' a'] | b'[ e' a' e' d' e'] | \once \override Flag.stencil = #(lambda (grob) (ly:round-filled-box '(0 . 2.2) '(0 . 0.45) 0)) cis'8 s4 } >> }
lower = \absolute { << { <a cis'>4. <b d'>8 <cis' e'>4 | <b d'> <a cis'> <gis b> | e4. } \\ { a2. e2. a,4. } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
