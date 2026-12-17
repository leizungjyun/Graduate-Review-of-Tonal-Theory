\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 389\pt }
global = { \omit Staff.TimeSignature\key g \minor s1*4 \time 2/4 s2 \time 4/4  }
upper = \absolute { d'2 f' | es' g' | f' as' | g' bes' | a'2 \bar "||" g'2 a' | g' fis' | g'1 \bar "||"  }
lower = \absolute { bes,2 b, | c cis | d d | es e | f2 \bar "||" es2 c | d d | g,1 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #10 } <<
 \new Staff << \global \upper >>
 \new Staff { \clef bass << \global \lower >> }
>> }
