\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 288\pt }
global = { \key c \minor \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { g'2 as' g' g' \bar "||" es' f' d' \once \override NoteColumn.force-hshift = #1.3 c' \bar "||" c'' c'' b' c'' } \\ { es'2 f' d' es' c' c' b c' g' as' g' g' } >> \bar "||"  }
lower = \absolute { << { c'2 c' b c' g as g es es' f' d' es' } \\ { c2 f, g, c c f, g, c c f, g, c } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #14 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
