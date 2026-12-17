\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 453\pt }
global = { \key g \major \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { b'4 d''8[ d''] | g''[ g''] b''4 | d'''16[ c''' d''' c'''] a''8[ a''16 b''] |
g''4 r8 g'\p | \parenthesize d''16[ c'' d'' c''] a'4 | \parenthesize c''16[ b' c'' b'] g'4 }
lower = \absolute { g,16[ b d b] g[ b d b] | g,16[ b d b] g[ b d b] | g,16[ c' d c'] fis[ c' d c'] | g,16[ b d b] g,8-. r | fis4 cis'16[ d' cis' d'] | g4 cis'16[ d' cis' d'] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
