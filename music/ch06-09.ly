\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 319\pt }
global = { \key g \major \time 4/4 }
upper = \absolute { \tempo "Allegro moderato" <b d' g' b'>2~\p_\markup\italic "dolce" <b d' g' b'>8 <d' g' b'>-.[ <d' g' b'>-. <d' g' b'>-.] | << { <g' b'>8([ <fis' a'>) <fis' a'>-. <fis' a'>-.] <fis' a'>([ <g' b'>) <g' b'>-. <g' b'>-.] } \\ { d'4 d'8[ d'] d'4 d'8[ d'] } >> | <d' g' b'>4( <c' e' c''>2)\sf\> <c' e' a'>4\! | <a d' fis'>2 }
lower = \absolute { <g, b, d g>2~ <g, b, d g>8 <g b>-.[ <g b>-. <g b>-.] |  <g b>8([ <d a>) <d a>-. <d a>-.] <d a>([ <b, g>) <b, g>-. <b, g>-.] |  <b, g>4( <a, e a>2) <c e a>4 | <d fis>2 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
