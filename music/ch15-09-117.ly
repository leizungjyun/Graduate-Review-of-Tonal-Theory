\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 543\pt }
global = { \key bes \major \time 4/4 \omit Staff.TimeSignature }
upper = \absolute { es''!8-![ es''-!] r c''\trill es''([ d'') c''-! bes'!-!] | a'16[ f'' c'' a'] f'[\change Staff = "down" c' a f] \change Staff = "up" r2 | <d' f'>4. g'16([ f']) es'8-![ d'-! c'-! bes-!] }
lower = \absolute { c'16[ f' e'! f'] a[ f' e' f'] bes[ f' e' f'] g[ f' d' f'] | f4 r <f,, f,>4 r | << { <f bes>4. s8 r2 } \\ { <bes,, bes,>2 s2 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
