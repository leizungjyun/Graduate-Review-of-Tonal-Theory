\version "2.24.4"
\include "common.ily"
\paper { indent = 0 }
global = { \key d \minor \time 4/4 \autoLineBreaksOff }
\score {
 \new StaffGroup <<
  \new GrandStaff <<
   \new Staff \absolute {
    \global d'8\p d'4 d' d' d'8~ | d'8 d'4 d' d' d'8~ |
    d'8 a4 f' e' d'8~ | d' cis'4 cis' cis' dis'8~ |
    dis' e'4 e' e' e'8~ | e' e'4 e' e' e'8~ | \hideNotes e'8
   }
   \new Staff \absolute {
    \global a8\p a4 a a a8~ | \repeat unfold 5 { a8 a4 a a a8~ | } \hideNotes a8
   }
  >>
  \new Staff \absolute {
   \clef alto \global f8\p f4 f f f8~ | f8 f4 f f f8~ |
   f8 f4 d e f8( | g) g4 g g g8~ | g g4 g g g8~ | g g4 g g g8~ | \hideNotes g8
  }
  \new Staff \absolute {
   \clef bass \global d2\p r4 r8 \tuplet 3/2 { a,16( b, cis } |
   d2) r4 r8 \tuplet 3/2 { a,16( b, cis } |
   d2) r4 r8 a,32( b, cis d | es2) r2 |
   cis2 r4 r8 a,16( b, | cis2) r4 r8 a,16( b, | \hideNotes cis8)
  }
 >>
}
