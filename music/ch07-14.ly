\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 444\pt }
global = { \key g \major \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { b'2 b' a' g' \bar "||" b' b' a' g' \bar "||" b' b'~ b' a' g' \bar "||" d'' c'' a' b' } \\ { g'2 g' fis' d' g' g' fis' d' g' g'~ g' fis' d' b' b'~ b' g' } >> \bar "||"  }
lower = \absolute { << { d'2 e' d' b d' e' c' b d' e' d' d' b g'~ g' d' d' } \\ { g,2 c d g, g, c d g, g, c d d g, g e fis g } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
