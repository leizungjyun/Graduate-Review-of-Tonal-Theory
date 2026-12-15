\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 320\pt }
global = { \key e \minor \omit Staff.TimeSignature }
upper = \absolute { \stemUp g'8[ fis'] e'[ b'] a'4 b'8[ a'] | g'1 \bar "||"
 e'4 g' fis'8[ e'] dis'4 | e'1 \bar "||"  }
lower = \absolute { \stemDown e4 g fis8[ e] dis4 | e1 | g8[ fis] e[ b] a4 b8[ a] | g1 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
