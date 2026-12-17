\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 475\pt }
global = { \time 3/8 \key g \major \omit Staff.TimeSignature }
upper = \absolute { b'16[ g' b' g' c'' g'] | d''16[ g' d'' g' e'' g'] | g'16[ fis' e' d' <a' c''>8-.] | <a' c''>8([ <g' b'>]) d''-.\ff | g''16[ d'' g'' d'' c''' d''] | b''16[ d'' b'' d'' fis'' d''] | g''8-.[ b'-. a'-.] | g'4\fermata\bar ":|." \key g \minor }
lower = \absolute { <g, g>4 <a, a>8-. | <b, b>4 <c c'>8-. | <d d'>4 fis8-. | g8([ g,]) r | <g, g>4 fis8-. | <g, g>4 c'8-. | b8-.[ d'-. d-.] | g8([ g,])\key g \minor }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
