\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 421\pt }
global = { \key g \minor \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { bes'8[ d'' g'' f''] es''[ d'' c'' bes'] | a'[ c'' f'' es''] d''[ c'' bes' a'] | g'[ bes' es'' d''] c''[ bes' a' g'] | fis'[ a' d'' c''] bes'8[\mordent a'] g'4 }
lower = \absolute { g4 bes c' es | f a bes d | es g a c | d fis g g, }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
