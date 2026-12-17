\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 456\pt }
global = { \time 2/4 \omit Staff.TimeSignature \key e \minor  }
upper = \absolute { <g' e''>8-![_\markup \italic "(cresc.)" <e'' g''>-!] <e'' c'''>-![ <e'' c'''>-!] |
<e'' c'''>-![ <a'' c'''>-! <d''' f'''!>-! <d''' f'''>-!] |
\key c \major \repeat unfold 4 { <d''' f'''>8-! } |
<d''' f'''>2~\f | <d''' f'''>2\laissezVibrer }
lower = \absolute { e16[ e' d d'] c[ c' b, b] | a,[ a g, g] f,![ f e, e] |
\key c \major d,[ d c, c] b,,[ b, a,, a,] |
g,,[ g, b,, b,] d,[ d fis, fis] | g,[ g b, b] d[ d' fis fis'] \clef treble }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #16 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
