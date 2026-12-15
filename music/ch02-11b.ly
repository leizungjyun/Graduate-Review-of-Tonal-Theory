\version "2.24.4"
\include "common.ily"
\include "figures-two.ily"
\paper { indent = 0 }
\score {
 <<
  \new PianoStaff <<
   \new Staff \absolute { \setting <<
    { a'2 f' e' d' g' a' | e'' d'' c'' d'' e'' c'' }
    \\ { e'2 d' c' d' b c' | a' f' e' d' g' e' }
   >> }
   \new Staff \absolute { \clef bass \setting <<
    { a2 a a a g e | a a a a b a }
    \\ { \bassLine \bassLine }
   >> }
  >>
  \new FiguredBass { \bassFigures \bassFigures }
 >>
}
