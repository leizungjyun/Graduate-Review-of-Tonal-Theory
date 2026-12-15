\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 412\pt }
global = { \key f \major \omit Staff.TimeSignature }
upper = \absolute { << { f'2 f' | g' f' \bar "||" f'2 f'4 g' | g'2 f' \bar "||" f'2 f'4 g' | e'2 f' } \\ { c'2 d' e' c' c' d' e' c' c'2 d'4 d' c'2 c' } >> \bar "||"  }
lower = \absolute { << { a2 bes~ bes a a bes~ bes a a2 bes4 bes~ bes2 a } \\ { f,2 bes, c f f, bes, c f f,2 bes,4 g, c2 f, } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
