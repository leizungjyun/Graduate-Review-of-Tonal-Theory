\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 510\pt }
global = { \key g \minor \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { r16\f a'([ es'' d''] c''[ bes' a' g']) | fis'16(\p[ g' a' gis'] a'[ b'! c'' b']) | c''8([_\markup \italic "dolce" fis']) fis'-.^([ fis'-.]) | g'8.(^\markup \center-column { \musicglyph "scripts.turn" \musicglyph "accidentals.sharp" }[ bes'16] d''8 d'') | c'''8([ fis'']) fis''-.^([ fis''-.]) }
lower = \absolute { c'4. cis'8 | d'8 r r4 | fis16[ d' a d'] c'[ d' a d'] | bes16[ d' g d'] bes[ d' g d'] | fis16[ d' a d'] c'[ d' a d'] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
