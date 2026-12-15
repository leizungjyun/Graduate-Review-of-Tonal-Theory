\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 451\pt }
global = { \key e \minor \omit Staff.TimeSignature }
upper = \absolute { \stemUp e'2 fis' | g' a' | b' a' | g' fis' | e'1 \bar "||"
 e''2 dis'' | e''4 d'' c''2 | g' a' | b'4 cis'' dis''2 | e''1 \bar "||"  }
lower = \absolute { \stemDown e2 dis | e4 d c2 | g, a, | b,4 cis dis2 | e1 |
 e2 fis | g a | b a | g fis | e1 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
