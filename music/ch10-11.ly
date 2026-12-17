\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 345\pt }
global = {  }
upper = \absolute { << { \slurDashed e''4( e'') d''( d'') | c''( c'') b' c'' } \\ { g'4 a' f' g' e' f' d' e' } >> \bar "||" << { \slurDashed e''4( e'') d''( d'') | c''( c'') b' c'' } \\ { \slurDashed g'4 a'( a') g'( g') f'( f') e' } >> \bar "||"  }
lower = \absolute { << { c'4 c' b b a a g g } \\ { c4 f b, e a, d g, c } >> \bar "||" << { c'4 c' b b a a g g } \\ { c4 f b, e a, d g, c } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
