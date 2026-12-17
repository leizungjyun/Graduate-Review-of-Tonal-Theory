\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 272\pt }
global = { \key c \minor \numericTimeSignature \time 4/4 }
upper = \absolute { << { es''4 des'' b' c'' \bar "||" es''4 des'' b' c'' \bar "||" \key c \major e''4 des'' b' c'' } \\ { c''4 as' g' g' | c'' as' g' g' | c'' as' g' g' } >> \bar "||"  }
lower = \absolute { << { g'4 f' f' es' | g' f' f' es' | \key c \major g' f' f' e' } \\ { c4 f g c | c des g c | c f g c } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
