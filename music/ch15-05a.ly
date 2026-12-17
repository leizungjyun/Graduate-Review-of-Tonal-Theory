\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 443\pt }
global = { \time 3/8 \key g \major \partial 8 }
upper = \absolute { g'8\f | b'16[ g' b' g' c'' g'] | d''16[ g' d'' g' e'' g'] | g'16[ fis' e' d' <a' c''>8-.] | <a' c''>8([ <g' b'>]) g'-. | b'16[ g' b' g' c'' g'] | d''16[ g' d'' g' e'' g'] | d''8-.[ g'-. fis'-.] | g'4\bar ":|." }
lower = \absolute { r8 | <g, g>4 <a, a>8-. | <b, b>4 <c c'>8-. | <d d'>4 fis8-. | g8([ g,]) r | <g, g>4 <a, a>8-. | <b, b>4 <c c'>8-. | b8-.[ d'-. d-.] | g8([ g,]) }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
