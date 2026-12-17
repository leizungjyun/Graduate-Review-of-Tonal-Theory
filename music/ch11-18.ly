\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 272\pt }
global = { \numericTimeSignature \time 4/4 }
upper = \absolute { << { c''4 cis'' d'' dis'' | e'' e'' f'' f'' | e''1 } \\ { g'4 g' f' a' g' bes' a' b'! c''1 } >> \bar "||"  }
lower = \absolute { << { e'4 e' d' fis' e' g' f' d' c'1 } \\ { c4 a, d b, e c f g c1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
