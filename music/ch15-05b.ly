\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 471\pt }
global = { \time 3/8 \key g \major \omit Staff.TimeSignature\partial 8 }
upper = \absolute { \bar ".|:" d''8\f | fis'16[ d'' fis' d'' g' d''] | c''16[ b' c'' a' b'8-!] | fis'16\p[ d'' fis' d'' g' d''] | c''16[ b' c'' a' b'8-!] | g''16\mf[ fis'' g'' b'' d''8] | e''16[ d'' e'' g'' d''8-!] | c''16[ b' c'' a' b' g'] | d'4 g'8-.\f }
lower = \absolute { r8 | <c c'>4 <b, b>8-. | <fis, fis>4 <g, g>8-. | <c c'>4 <b, b>8-. | <fis, fis>4 <g, g>8-. | <b, b>4 <b, b>8-. | <c c'>4 <b, b>8-. | a8-.[ fis-. g-.] | d8([ d,]) r }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
