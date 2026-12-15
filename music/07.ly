\version "2.24.4"
\include "common.ily"
\paper { indent = 0 }
global = { \key aes \major \time 3/4 }
\score {
 \new PianoStaff <<
  \new Staff \absolute {
   \global
   <aes' c''>4.(\p_\markup\column { \italic "con amabilità" \italic "(sanft)" }
   <es' aes'>8) <es' aes'>8. <es' aes'>16 |
   <g' des''>4 <g' bes'>2 |
   <aes' es''>4.(\< <aes' des''>8) <aes' es''>-. ( <aes' f''>-. )\! |
   << { es''8.\p(\< d''16) des''8\!\fermata\trill\> des''32\![ c'' des'' es''] \grace { des''16[ es''] } f''8[\> es''16 des'']\! }
      \\ { g'4 g'8\fermata s4. } >> |
   c''4.( s8) }
  \new Staff \absolute {
   \global \clef bass <aes, es>4. <c es>8 <c es>8. <c es>16 |
   <bes, es>4 <des es>2 |
   << { es8( aes c' bes) c' des' } \\ { c4.( f8)-. es-. des-. } >> |
   <es bes>4 <es bes>8\fermata r8 r4 | \clef treble aes16 <c' es'> <c' es'> <c' es'> }
 >>
}
