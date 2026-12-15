\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 268\pt }
global = { \key c \minor \omit Staff.TimeSignature \time 3/4 }
upper = \absolute { << { g'2. | f'4 g' as' | g'2 f'4 | es'2. } \\ { es'2. \once \override NoteColumn.force-hshift = #1 \parenthesize es'4 es' d' d'2. c' } >> \bar "||"  }
lower = \absolute { << { c'2. c'4 c' c' b2. g } \\ { c2. as,4 g, f, g,2. c } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
