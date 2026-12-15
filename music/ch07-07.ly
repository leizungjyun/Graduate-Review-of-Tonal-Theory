\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 217\pt }
global = { \time 3/4 }
upper = \absolute { <c'' e''>4->-! <b' e''>8-![ <b' e''>-!] <a' e''>4-! |
 <f'' a''>->-! <e'' a''>8-![ <e'' a''>-!] <d'' a''>4-! |
 <c'' e''>-> <b' e''> <a' e''> | << { e''4 e'' e'' } \\ { gis'4 fis' e' } >> }
lower = \absolute { a,4 <e a c'> <e a c'> | a, <f a d'> <f a d'> | a, <e a c'> <e a c'> | e, <e b d'> <e b d'> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
