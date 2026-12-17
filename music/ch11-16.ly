\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 448\pt }
global = { \omit Staff.TimeSignature \time 7/4 s1*14/4 \time 9/4 }
upper = \absolute { << { e''4 d'' c'' bes' a' g' g' \bar "||" e''4 d'' c'' bes' a' g' g' \bar "||" e''4 d'' c'' bes' a' g' f' f' e' } \\ { c''4 gis' a' e' f' d' e' \bar "||" c''4 b' a' g' f' d' e' \bar "||" c''4 b' a' g' f' e' d' d' c' } >> \bar "||"  }
lower = \absolute { << { g'4 e' e' c' c' b c' \bar "||" g' e' e' c' c' b c' \bar "||" g' f' e' des' c' bes a b g } \\ { c'4 b a g f g c \bar "||" c' gis a e f g! c \bar "||" c' gis a e f cis d g c! } >> \bar "||"  }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff << \global \upper >>
 \new Staff { \clef bass << \global \lower >> }
>> }
