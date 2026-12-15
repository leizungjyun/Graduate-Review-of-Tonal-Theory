\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 261\pt }
global = { \key g \major \omit Staff.TimeSignature }
upper = \absolute { << { b'2 c''~ | c'' b' \bar "||" \key g \minor bes' c''~ | c'' bes' } \\ { g'2 g' fis' g' g' g' fis' g' } >> \bar "||"  }
lower = \absolute { << { d'2 e' d' d' \key g \minor d' es' d' d' } \\ { g2 c d g g c d g } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
