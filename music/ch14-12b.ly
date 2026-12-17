\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 454\pt }
global = { \key g \major \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { \parenthesize b'16[ a' b' a'] fis'4 | \parenthesize a'16[ g' a' g'] d''4 |
d''16[ c'' d'' c''] a'4_\markup \italic "cresc." | c''16[ bes' c'' bes'] g'4 | g''16[ cis'' g'' cis''] g'4 | g''16[ cis'' g'' cis''] g'4 }
lower = \absolute { a4 cis'16[ d' cis' d'] | b4 cis'16[ d' cis' d'] | fis4 es'16[ d' es' d'] | g4 es'16[ d' es' d'] | e!4 g16[ bes g bes] | es4 g16[ bes g bes] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #14 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
