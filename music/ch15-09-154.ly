\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 562\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { bes'16[ c'' d'' c''] bes'[ as'! g' fis'] g'[ c'' es'' d''] c''[ bes' a'! g'] | f'!16[ bes' d'' f''] << { bes''8[ <bes' d''>] } \\ { s8 \once \override NoteHead.transparent = ##t bes'8 } >> <d'' f''>8([ <c'' es''>) <bes' d''>-! <a' c''>-!] | bes'8-![ bes'16( d''] c''[ es'' d'' f'']) es''8-![ bes''16( d'''] c'''[ es''' d''' f''']) }
lower = \absolute { d4 r es r | f8([ bes d' bes]) f([ c' es' c']) | <bes d'>8 r \clef treble << { a'8([ as'!]) g' bes'([ a'! as'!]) } \\ { r4 bes8 r r4 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
