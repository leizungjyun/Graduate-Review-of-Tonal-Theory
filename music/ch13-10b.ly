\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 141\pt }
global = { \time 6/8 }
upper = \absolute { << { c''8[ c''16 c'' c''8] d''[ c'' d''] | e''2. } \\ { a'8[ a'16 a' a'8] as'4 as'8 | g'2. } >> \bar "||"  }
lower = \absolute { << { c'4 c'8 c'4 c'8 | c'2. } \\ { f4 f8 f4 f8 | c2. } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
