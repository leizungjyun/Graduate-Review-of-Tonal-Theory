\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 549\pt }
global = { \key c \minor \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { <fis' c''>8 r r4 <c'' es''>8 r | <b'! d''>8 r <c'' f''!>8\sf r r4\p | r4 r8. <c'' f''>16 <b'! g''>8 r | c''8 r r4 r \bar "||"  }
lower = \absolute { as,!16[ c es as] c'[ es' fis' fis'] fis'[ fis' fis' fis'] |
g'16[ es' b! g] as[ c' f' as'] f'[ c' as f] |
c16[ as, f, c,] as,,[ c, f, as,] g,[ d, b,,! g,,] | c,16[ es, g, c] g,[ c es g] es[ c g, es,] \bar "||"  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
