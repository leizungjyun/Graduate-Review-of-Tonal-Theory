\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 457\pt }
global = { \time 3/4 \omit Staff.TimeSignature }
upper = \absolute { \bar ".|:" a''4 c''!4. c''8 | c''2 b'!4 | g'' bes'4. bes'8 | bes'2 a'4 |
f'' es'' g'' | cis''4. cis''8 d''4~ | d''8[ e''] e''4. d''8 | d''2. \bar ":|."  }
lower = \absolute { fis4 d fis | g g,2 | e4 c e | f f,2 | f4 g2 | a4. g8 f4 | g a a, | d2. }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
