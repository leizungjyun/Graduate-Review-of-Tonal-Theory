\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 476\pt }
global = { \time 3/8 \key g \minor \omit Staff.TimeSignature\partial 8 }
upper = \absolute { \bar ".|:" r8 \clef bass | r8\p fis[( a]) | r8 g[( d']) | <a c'>4( <g bes>8) | <fis a>8 r \clef treble <bes' d''>\mf | <a' c''>4( <g' bes'>8) | <fis' a'>8 r \clef bass <bes d'>\p | <a c'>4( <g bes>8) | <fis a>8 r r \clef treble }
lower = \absolute { r8 | <d, c>4 r8 | <d, bes,>4 r8 | r8 fis[( \parenthesize g]) | d8([ d,]) r | r8 <fis, fis>[( <g, \parenthesize g>]) | d8([ d,]) r | r8 <fis, fis>[( <g, \parenthesize g>]) | d8([ d,]) r \clef treble }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
