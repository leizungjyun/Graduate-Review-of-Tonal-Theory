\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 451\pt }
global = { \omit Staff.TimeSignature \time 9/4 }
upper = \absolute { << { g'4 a' a' b' b' c'' c'' b' c'' \bar "||" g'4 a' a' b' b' c'' c'' b' c'' \bar "||" g'4 a' a' b' b' c'' c'' b'! c'' } \\ { e'4 e' f' f' g' g' a' g' e' \bar "||" e'4 e' f' fis' g' g' a' g' e' \bar "||" e'4 g' f' a' g' bes' a' g' g' } >> \bar "||"  }
lower = \absolute { << { c'4 a d' b e' c' f' d' c' \bar "||" c'4 a d' b e' c' f' d' c' \bar "||" c'4 e' d' fis' e' g' f'! d' e' } \\ { c4 c d d e e f g c \bar "||" c cis d dis e e f g c! \bar "||" c cis d dis e e f g c! } >> \bar "||"  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
