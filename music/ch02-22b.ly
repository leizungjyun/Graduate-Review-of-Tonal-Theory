\version "2.24.4"
\include "common.ily"
\paper { indent = 59\pt paper-width = 370\pt }
global = { \key f \major }
mute = \markup\italic "Con Sordino"
pulse = { \tuplet 6/4 { c'2.:8 } }
\score { \new StaffGroup <<
 \new GrandStaff <<
  \new Staff \with { instrumentName = "Violino I." } {
   \global R1 | f''4..(\p^\mute c''16) a''4..( f''16) | c'''2. bes''16 a'' g'' f'' |
  }
  \new Staff \with { instrumentName = "Violino II." } {
   \global \tupletDown \tuplet 3/2 { c'8^\mute\p c' c' } \repeat unfold 3 { \tuplet 3/2 { c'8 c' c' } }
   \repeat unfold 4 { \pulse }
  }
 >>
 \new Staff \with { instrumentName = "Viola." } {
  \clef alto \global <<
   { \omit TupletNumber \omit TupletBracket \tuplet 3/2 { c'8^\mute c' c' } \repeat unfold 3 { \tuplet 3/2 { c'8 c' c' } }
     \repeat unfold 4 { \pulse } }
   \\ { \tuplet 3/2 { a8\p a a } \repeat unfold 3 { \tuplet 3/2 { a8 a a } }
     \repeat unfold 4 { \tuplet 6/4 { a2.:8 } } }
  >>
 }
 \new Staff \with { instrumentName = \markup\center-column { "Violoncello e" "Basso." } } {
  \clef bass \global f8\p r a r c' r r4 | f8 r a r c' r r4 | f8 r a r c' r f r |
 }
>> \layout { \context { \Voice \omit TupletBracket } } }
