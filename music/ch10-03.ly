\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 354\pt }
global = {  }
upper = \absolute { << { e''4 f'' d'' e'' | c'' d'' b' c'' } \\ { g'4 a' f' g' e' f' d' e' } >> \bar "||" \key c \minor << { es''4 f'' d'' es'' | c'' d'' b' c'' } \\ { g'4 as' f' g' es' f' d' es' } >> \bar "||"  }
lower = \absolute { << { c'4 c' b b | a a g g } \\ { c4 f b, e a, d g, c } >> \bar "||" \key c \minor << { c'4 c' bes bes | as as g g } \\ { c4 f bes, es as, d g, c } >> \bar "||" }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
