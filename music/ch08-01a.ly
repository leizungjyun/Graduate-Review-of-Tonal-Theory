\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 367\pt }
global = {  }
\score { \new StaffGroup \with { \remove Span_bar_engraver } <<
 \new Staff { \global \tuplet 3/2 4 { g'8 g' g' g' e' g' a' a' a' a' a' a' | a' a' a' a' f' a' b' b' b' b' b' b' } \bar "||"  }

 \new PianoStaff <<
  \new Staff { \global \tuplet 3/2 4 { <e g c'>8 q q q q q <c' e' a'> q q q q q | <f a c'> q q q q q <g b d'> q q q q q } }
  \new Staff { \clef bass \global \tuplet 3/2 4 { <c, c>8 q q q q q <a,, a,> q q q q <g,, g,> | <f,, f,> q q q q <fis,, fis,> <g,, g,> q q q q q } }
 >>
>> }
