\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 425\pt }
global = { \key g \major \time 6/8 \partial 8 }
upper = \absolute { d''8 | b''4( d''8) a''4( c''8) | <b' g''>4 r8 r r g' | d''4( g'8) e''4( g'8) }
lower = \absolute { r8 | g,16[ a, b, c d e] fis[ g a d e fis] | g[ a b c' d' e'] fis'[ g' fis' e' d' c'] | b[ a b g a b] c'[ b c' a b cis'] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
