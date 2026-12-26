\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 510\pt }
global = { \key g \minor \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { \grace { a'16[ bes' c''] } bes'16([ a' g' f'] e'![ f' g' f']) | es''!8([_\markup \italic "(dolce)" a']) a'-.^([ a'-.]) | bes'8.(^\turn[ d''16] f''8) f'' | es'''8([ a'']) a''-.^([ a''-.]) | bes''8.(^\turn[ d'''16] f'''8) f' | es''8([ a']) a'-.^([ a'-.]) }
lower = \absolute { \grace { s8. } <f c'>4 r | a16[ f' c' f'] es'[ f' c' f'] | d'16[ f' bes f'] d'[ f' bes f'] | a16[ f' c' f'] es'[ f' c' f'] | d'16[ f' bes f'] d'[ f' bes f'] | a16[ f' c' f'] es'[ f' c' f'] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
