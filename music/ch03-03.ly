\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 302\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { r8 c'' b'[ c''] e''[ g''] e''[ f''] | e''[ c''] g'[ a'] g'[ f'] g'4 \bar "||" }
lower = \absolute { c1~ c }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #16 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
