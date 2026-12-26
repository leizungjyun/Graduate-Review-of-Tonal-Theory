\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 307\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { g'4 a' g'2 \bar "||" e'4 d' c'4 s4 \bar "||" e'2. d' \bar "||" c''4 e'' e'' d'' } \\ { e'4 f' e'2 c'4 b c'4 s4 c'2. b e'4 g' g'2 } >> \bar "||"  }
lower = \absolute { << { c'1 g4 g g4 s4 g2. g g4 c' c' b } \\ { c1 c4 d e4 s4 c,4 g, e g,2. c4 c g,2 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
