\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 193\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { \omit Stem << { e''4^( c'') \bar "|" b'^( d'') } \\ { g'_( e') g'_( b') } >> \bar "|" <g' c''> \bar "|" <g' d''> \bar "||" }
lower = \absolute { << { c'4 s d' s e'4 b } \\ { c4 s g s c g, } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
