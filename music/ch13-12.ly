\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 382\pt }
global = { \key bes \major \omit Staff.TimeSignature }
upper = \absolute { <f' bes' d''>4 <f' c'' es''> <f' bes' d''> <fis' a' d''> | <g' c''> <f' a' c''> <f' bes' d''>2 \bar "||" <f' bes' d''>4 <f' c'' es''> <f' bes' d''> <fis' a' d''> | <g' bes' d''>4 <g' c''> <f' a' c''> <f' bes' d''> \bar "||"  }
lower = \absolute { bes4 a bes d' | es' f' bes2 | bes4 a bes d' | g es f bes }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
