\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 324\pt }
global = { \key g \major \omit Staff.TimeSignature }
upper = \absolute { << { b'2 a' | fis' g' \bar "||" \key g \minor bes' a' | fis' g' \bar "||" \key g \minor bes' a' | fis' g' } \\ { g'2 e' d' d' g' es' d' d' g' es' d' d' } >> \bar "||"  }
lower = \absolute { << { d'2 c' a b \key g \minor d' c' a bes \key g \minor d' c' a bes } \\ { g2 a d g, g a d g, g es d g, } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #14 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
