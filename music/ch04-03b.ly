\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 455\pt }
global = { \omit Staff.TimeSignature }
upper = \absolute { \stemUp e''2 d'' | c'' b' | g' g' \bar "||" \key c \minor b' c'' | d' e' \bar "|." }
lower = \absolute { c2 g | e g | c g | \key c \minor g c | g c | }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
