\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 455\pt }
global = { \key e \minor \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { g''8.[ a''16] b''8[ b''] | a''[ c'''] r a'' | fis''[ fis''] g''16[ fis'' e'' d''] | g''4 r8 \bar ":|."  }
lower = \absolute { e16[ b g b] e[ b g b] | c16[ a e a] c[ a e a] | d[ c' a c'] d[ c' a c'] | <g b>4 g,8 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #10 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
