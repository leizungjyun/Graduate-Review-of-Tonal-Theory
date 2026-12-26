\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 451\pt }
global = { \key c \minor \omit Staff.TimeSignature \set Score.currentBarNumber = #29 }
upper = \absolute { << { b'!8[ c''] f'16[ es' d' c'] c'8 c''16[ b'] c''8[ g'] |
 as'8[ c''16 b'] c''8[ d''] g'[ c''16 b'] c''8[ d''] |
 f'16[ g'] as'4 g'16[ f'] e'2 } \\ { f'16[ d' es' c'~] c'8[ b] c'4 r8 e'! |
 f'4 r8 <f' as'! b'!> f'[ es'16 d'] es'8[ <f' as'>] |
 <b d'>8 r <b d'> r <g c'>2 } >> }
lower = \absolute { d8[ c g g,] <c, c>2~ | <c, c>1~ | <c, c>1 \bar "||"  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
