\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 510\pt }
global = { \key g \minor \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { g'8.(^\markup \center-column { \musicglyph "scripts.turn" \musicglyph "accidentals.sharp" }[ a'16] b'!16[ g' a' b']) | c''8.(^\markup \center-column { \musicglyph "scripts.turn" \musicglyph "accidentals.natural" }[ d''16] es''[ e''! f'' fis'']) | g''4(\f g''8.)^\markup \center-column { \musicglyph "scripts.turn" \musicglyph "accidentals.sharp" }[ a''16] | bes''4\sf cis'4\sf | d'8 d''4\p cis''16([ d''] | es''16[ d'' c''! bes'] a'[ bes' c'' fis']) }
lower = \absolute { g16[ d' g d'] f![ d' g d'] | es16[ c' g c'] c[ g es g] | cis16[ bes e! bes] g[ bes e bes] | cis16[ bes e! bes] g[ bes cis bes] | d16[ d' g d'] bes[ d' g d'] | d16[ d' a d'] c'[ d' a d'] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
