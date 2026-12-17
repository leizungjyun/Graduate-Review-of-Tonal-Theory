\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 357\pt }
global = {  }
upper = \absolute { << { e''4 d'' f'' e'' | g'' f'' f'' e'' } \\ { g'4 g' a' a' b' a' g' g' } >> \bar "||" \key c \minor << { es''4 d'' g'' f'' | as'' f'' g''2 } \\ { g'4 g' bes' bes' c'' c'' b'2 } >> \bar "||"  }
lower = \absolute { << { c'4 b d' c' e' c' b c' } \\ { c4 g d a e f g c } >> \bar "||" \key c \minor << { c'4 bes es' d' f' c' d'2 } \\ { c4 g es bes f as g2 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
