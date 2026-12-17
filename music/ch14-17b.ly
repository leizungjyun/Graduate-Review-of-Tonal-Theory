\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 462\pt }
global = { \key des \major \time 12/8 \omit Staff.TimeSignature }
upper = \absolute { <d'! d''!>8(\ppp[ <e'! e''!>] <d' d''>4 <a! a'!>) <b! b'!>2.-> | <d'! d''!>8([ <e'! e''!>] <d' d''>4 <a! a'!>) <bes! bes'!>2.\f^\markup \italic "a tempo" | <c' c''>2._\markup \italic "cresc." <des'! des''!> }
lower = \absolute { d,!8([ a,! d! fis d a,)] d,8([ g,! d g! d g,)] | d,!8([ a,! d! fis d a,)] g,!8([ cis e! bes! e cis)] | as,!([ es! ges! beses as! as,)] des,!([ as, des! as des as,)] }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #17 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
