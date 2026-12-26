\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 550\pt }
global = { \key g \minor \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { g''8.(^\markup \center-column { \musicglyph "scripts.turn" \musicglyph "accidentals.sharp" }[ bes''16] d'''8) d' | c''8([ fis']) fis'-.^([ fis'-.]) | g'8.(^\markup \center-column { \musicglyph "scripts.turn" \musicglyph "accidentals.sharp" }[ a'16] b'!16[ g' a' b']) | c''8.(^\markup \center-column { \musicglyph "scripts.turn" \musicglyph "accidentals.natural" }[ d''16] es''[ f'' g'' es'']) | d''8([ es''16 d''] f''[ es'' d'' c'']) | bes'8.(^\turn[ bes'16] d''[ c'' bes' a']) }
lower = \absolute { bes16[ d' g d'] bes[ d' g d'] | fis16[ d' a d'] c'[ d' a d'] | bes16[ d' g d'] f![ d' g d'] | es16[ c' g c'] c[ g es g] | bes,16[ g d g] c[ a es a] | d16[ bes g bes] d[ c' fis c'] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
