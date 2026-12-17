\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 467\pt }
global = { \key g \major \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { fis''16[ d'' fis'' d''] a'4_\markup \italic "dim." | fis''16[ d'' fis'' d''] a'4 | g''16[ des'' g'' des''] g'4 | g''16[ des'' g'' des''] g'4 |
c''4\pp es''8[ es''] | as''[ as''] c'''4 | es'''16[ des''' es''' des'''] bes''4 }
lower = \absolute { d4 a16[ d' a d'] | d4 a16[ d' a d'] | es4 g16[ bes g bes] | es4 g16[ bes g bes] |
<as c'>8[ <as c' es'> <as c' es'> <as c' es'>] | <as c' es'>[ <as c' es'> <as c' es'> <as c' es'>] |
<as des' es' as'>[ <as des' es' as'> <as des' es' as'> <as des' es' as'>] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
