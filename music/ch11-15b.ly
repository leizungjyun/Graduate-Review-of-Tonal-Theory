\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 255\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { e''4 d'' c'' bes' a' g' g' } \\ { c''4 b' a' g' f' d' e' } >> \bar "||"  }
lower = \absolute { << { g'4 gis' e' e' c' b c' } \\ { c'4 e' a c' f g c } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
