\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 224\pt }
global = { \key d \minor \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { g'4 \bar "|" f' e' d' \bar "|" s c'' \bar "|" bes' a' g' \bar "|" <e' a'>1 }
lower = \absolute { <cis a>4 <d a> <e a> <f a> s <fis d'> <g d'> <a d'> <bes d'> <a cis'>1 }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
