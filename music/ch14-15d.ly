\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 456\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { << { c''4 b' c'' d'' | e'' es'' d'' c'' | bes' bes' c'' c'' | d'' b'! a'2 } \\ { a'4 b' a' gis' | a' a' f' a' | f' g' g' a' | bes' gis' e'2 } >> \bar "||"  }
lower = \absolute { << { e'4 e' e' d' | c' c' d' es' | f' es' es' f' | f' e' c'2 } \\ { a,4 gis, a, b, | c f bes, c | d es es es | d e! a,2 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #16 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
