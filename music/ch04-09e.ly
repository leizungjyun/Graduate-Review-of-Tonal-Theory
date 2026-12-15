\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 285\pt }
global = { \numericTimeSignature \time 4/4 }
upper = \absolute { << { c''16[ e'' d'' c''] b'[ g' a' b'] c''16[ e''8 c''16] d''4 |
 e''16[ g'' f'' e''] e''[ d'' c'' d''] d''[ f'' e'' d''] c''4 } \\ { g'4 g' g' g' | g'2 g'16[ a' g' f'] e'4 } >> \bar "||" }
lower = \absolute { << { e'16[ g' f' e'] d'[ b c' d'] e'8[ d'] c'[ b] |
 e'8[ d'16 c'] c'[ b a b] b8.[ a16] g4 } \\ { c4 g c g, | c g, c c } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
