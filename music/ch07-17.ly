\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 451\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { << { e'2 d'4 d' | c'1 \bar "||" e'2 f'4 f' | e'1 \bar "||" e'2 f'4 f' | e'1 \bar "||" \key c \minor es'2 f'4 f' | es'1 } \\ { c'2 c'4 b \once \override NoteColumn.force-hshift = #1.7 c'1 c'2 d'4 d' c'1 c'2 c'4 d' c'1 c'2 c'4 d' c'1 } >> \bar "||"  }
lower = \absolute { << { g2 a4 g g1 g2 a4 g g1 g2 a4 g g1 \key c \minor g2 c'4 g g1 } \\ { c2 f4~ f e1 c2 c4 b, c1 c2 a,4 b, c1 c2 a,4 b, c1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
