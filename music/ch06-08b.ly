\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 345\pt }
global = { \key c \minor \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { << { f''2 g'' } \\ {  <c'' \tweak X-offset #1.2 c''>2 <b' d''> } >> \bar "||" as'2 b'! \bar "|" c'' b'! \bar "|" d'' b'! \bar "||"  }
lower = \absolute { as2 g f g f g f g }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
