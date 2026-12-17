\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 152\pt }
global = { \key c \minor \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { g'2 fis' f'! } \\ { es'2 es' des' } >> \bar "||"  }
lower = \absolute { << { c'2 c' as } \\ { c2 as, des } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #14 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
