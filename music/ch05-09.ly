\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 297\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { c''4 \bar "|" b' a' g' \bar "|" g'2. \bar "||" \key c \minor c''4 \bar "|" b' a' g' \bar "|" g'2. } \\ { g'4 g' f' d' e'2. \key c \minor g'4 g' f' d' es'2. } >> \bar "||"  }
lower = \absolute { << { c'4 d' c' d' c'2. \key c \minor c'4 d' c' d' c'2. } \\ { e4 g a b c'2. \key c \minor es4 g a b c'2. } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
