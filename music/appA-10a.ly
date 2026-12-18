\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 421\pt }
global = { \key g \minor \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { <g' bes' d''>4. <bes' d''>8 <g' c'' es''>4. <c'' es''>8 | <a' c''>4. <a' c''>8 <f' bes' d''>4. <a' c''>8 | <g' bes'>4. <g' bes'>8 <a' c''>4. <g' bes'>8 | <fis' a'>4 d'' bes'8.[^\mordent a'16] g'4 }
lower = \absolute { << { g8[ f es d] c[ d es c] | f[ es d c] bes,[ c d bes,] | es'[ d' c' bes] a[ bes c' a] | d'[ c' bes a] g[ d bes, d] } \\ { g,8[ f, es, d,] c,[ d, es, c,] | f,[ es, d, c,] bes,,[ c, d, bes,,] | es[ d c bes,] a,[ bes, c a,] | d[ c bes, a,] g,4 s } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
