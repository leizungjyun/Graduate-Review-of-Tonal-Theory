\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 448\pt }
global = { \key e \major \time 2/4 \partial 8 }
\score { <<
 \new Staff { \global \autoBeamOff \once \omit Slur gis'16([^\markup\italic "dolce" a']) | b'8 b' r e'' | dis'' cis'' r8. a'16 | gis'8 fis' r8. b'16 | a'8 gis' r }
 \addlyrics { Ad -- di -- o mia vi -- ta, mia vi -- ta, ad -- di -- o, }
 \addlyrics { \override LyricText.font-shape = #'italic Fare __ well _ my li -- "fe," my li -- "fe," Fare __ _ "well," }
 \new PianoStaff <<
  \new Staff { \global r8 | \repeat unfold 2 { r16 b16[( <e' gis'> b)] } | \repeat unfold 2 { r16 cis'[( <e' a'> cis')] } | \repeat unfold 2 { r16 b[( <dis' fis'> b)] } | r16 b[( <e' gis'> b)] <e' gis'>4 }
  \new Staff { \clef bass \global r8 | e,4 e | a, a | b, b | e e, }
 >>
>> }
