\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 458\pt }
global = { \key c \minor \time 3/4 \omit Score.BarNumber }
upper = \absolute { r4 d'16[ es' g' c''] d''[ es'' g'' c'''] |
 b''[ as'' g'' d''] b'![ as' g' d'] es''8.[ d''16] |
 r4 d'16[ es' g' c''] d''[ es'' g'' c'''] | \break
 d'''16[ b''! as'' g''] d''[ b'! as' g'] << { b'8.[ d''16] } \\ { as'8.[ b'16] } >> |
 es'16[ g c' es'] g'[ c'' d'' es''] g''[ c''' d''' es'''] |
 d'''[ g''' es''' d'''] b''![ g'' d'' b'!] g'[ d' b! \change Staff = "low" g] |
 \change Staff = "high" c'16[ es' c' \change Staff = "low" g] s2 \bar "||"  }
lower = \absolute { << { d16[ es g c'] s4 as8.[ g16] | s2 b16[ as g d] | d[ es g c'] s4 as8.[ g16] |
 s2 d'16[ b as g] | s2. | s2. | s4 es16[ c g, es,] s4 } \\ { <c, c>4 <c,, c,>2 | <g,, g,>2. | <c, c>4 <c,, c,>2 |
 <g,, g,>2. | <c, c>4 <c,, c,>2 | <g,, g,>2. | <c, c>2 <c,, c,>4 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff = "high" { \global \upper }
 \new Staff = "low" { \clef bass \global \lower }
>> }
