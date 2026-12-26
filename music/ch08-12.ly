\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 380\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { << { c''8. c''16 c''8 c'' b'4 g' | a'4 c''8 c'' g'4. g'8 | f'16 f'8. g'8 f' e' g' c''8 c''16 c'' | c''8[ a'] b'[ c''] d''2 } \\ { <e' g'>2 <e' g'> <c' f'> <c' e'> <b d'> <g c'> <fis' a'> <g' b'> } >> }
lower = \absolute { c2 e | f c | g, c | d g, }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
