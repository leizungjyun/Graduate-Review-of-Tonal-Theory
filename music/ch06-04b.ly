\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 181\pt }
global = { \key g \minor \partial 4 }
upper = \absolute { << { g'4 | g' a' bes' c'' | d''2.\fermata } \\ { d'4 d' d' d' g' fis'2.\fermata } >> \bar "||"  }
lower = \absolute { << { bes4 bes a g g a2.\fermata } \\ { g,4 g fis g es d2.\fermata } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
