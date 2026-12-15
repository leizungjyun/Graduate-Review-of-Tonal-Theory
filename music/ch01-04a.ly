\version "2.24.4"
\include "common.ily"
\paper { indent = 57\pt }
global = { \key g \minor \time 4/4 }
violinMusic = \absolute {
 g''8\f g''4 g'' g'' g''8 | d''8 d''4 d'' d'' d''8 |
 es''8 es''4 es'' es'' es''8 | fis'8 fis'4 fis' fis' fis'8 |
 g'8 bes' d'' g'' bes''16( a'' g'' fis'' g''4-.) |
}
\score {
 \new StaffGroup <<
  \new Staff \with { instrumentName = "Oboi." } \absolute {
   \global g''1\f | d'' | es'' | fis' | g'4 r bes''16( a'' g'' fis'' g''4-.) |
  }
  \new GrandStaff <<
   \new Staff \with { instrumentName = "Violino I." } { \global \violinMusic }
   \new Staff \with { instrumentName = "Violino II." } { \global \violinMusic }
  >>
  \new Staff \with { instrumentName = "Viola." } \absolute {
   \clef alto \global { g'8\f g'4 g' g' g'8 | d'8 d'4 d' d' d'8 |
   es'8 es'4 es' es' es'8 | fis8 fis4 fis fis fis8 | g4 r bes'16( a' g' fis' g'4-.) |
  }
  }
  \new Staff \with { instrumentName = \markup\left-column { "Violoncello e" "Basso." } } \absolute {
   \clef bass \global g'4\f g' g' g' | d' d' d' d' | es' es' es' es' | fis fis fis fis |
   g r bes16( a g fis g4-.) |
  }
 >>
}
