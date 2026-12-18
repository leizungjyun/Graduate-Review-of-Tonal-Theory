\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 552\pt }
global = { \key c \minor \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { r16 c'16[ es' fis'] c''[ es'' fis'' fis''] fis''[ fis'' fis'' fis''] |
g''16[ es'' c'' g'] as'[\sf c'' f''! as''] c'''[\p f''' as''' f'''] |
c'''16[ as'' f'' c''] as'[ f' c' as] g[ b! d' g'] | es'16[ c' \change Staff = "down" g es] \change Staff = "up" r4 r \bar "||"  }
lower = \absolute { <as,! c fis>8 r r4 \clef treble <as c' es' fis'>8 r |
<g c' es' g'>8 r \clef bass <f! as c' f'!>8\sf r r4 |
r4 r8. f,16 g,8 r | << { s4 g16[ es c g,] c[ es g es] } \\ { c8 r s2 } >> \bar "||"  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
