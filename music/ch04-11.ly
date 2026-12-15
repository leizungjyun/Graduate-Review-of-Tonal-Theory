\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 257\pt }
global = { \key d \minor \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { \omit Stem \slurDown a'4\( f''( e'' d'')\) a'( f'') d'' \slurUp e''( g'' f'' e'') a'( g'' e'') f'' \bar "||" }
lower = \absolute { \stemDown s2. d4 s2. a,4 s1 s2 d4 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #10 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
