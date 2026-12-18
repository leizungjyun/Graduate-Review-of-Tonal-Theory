\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 535\pt }
global = { \key g \minor \time 6/8 \omit Staff.TimeSignature }
upper = \absolute { << { r8 c''([ b']) r d''([ c'']) | r es''([ d'']) r f''([ es'']) } \\ { <f'! as'>4. g' | g' g' } >> | r8 es''([ g']) r g'([ fis']) | <c' a'>4. <bes g'>4 d''8( | c''[ b' as'] g'[ as'' g'']) }
lower = \absolute { << { d'4. es' } \\ { g2. } >> | <g b>4. <c c'> | <d bes des'>4. <d a c'> | << { g,8([ d fis] g4) r8 } \\ { g,4.~ g,4 s8 } >> | <d'! f'!>4 r8 r4 b,!8 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
