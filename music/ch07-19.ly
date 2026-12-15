\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 272\pt }
global = { \key g \minor \time 3/8 }
upper = \absolute { \tempo "Andante." << { d'8([\p_\markup\italic "espr." bes'] d') | c'([ d') es'~] | es'([ d') c'] | a } \\ { bes4 bes8 g4. <fis a>4. g8 } >> }
lower = \absolute { <g, g>4 <f, f>8 | <es, es>[ <d, d> <c, c>] | <d, d>4 <d,, d,>8 | <g,, g,> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
