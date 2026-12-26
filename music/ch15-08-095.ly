\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 510\pt }
global = { \key g \minor \time 2/4 \omit Staff.TimeSignature }
upper = \absolute { g'8 g''4-> cis''16([ d''] | es''16[ d'' c''! bes'] a'[ bes' c'' fis']) | g'8\pp[ \change Staff = "down" <g bes d'> <g bes d'> <g bes d'>]  | \stemUp <a c' d'>8[ <a c' d'> <a c' d'> <a c' d'>] \stemNeutral  | \change Staff = "up" g'8[ \change Staff = "down" <g bes d'> <g bes d'> <g bes d'>] | \stemUp <a c' d'>8[ <a c' d'> <a c' d'> <a c' d'>] \stemNeutral  | \change Staff = "up" g'8[ \change Staff = "down" <g bes d'> <g bes d'> <g bes d'>] }
lower = \absolute { d16[ d' g d'] bes[ d' g d'] | d16[ d' a d'] c'[ d' a d'] | \stemDown g4 r8 d, | \stemDown c8_([\sf fis,) fis,-._( fis,-.]) | << { \once \override NoteHead.extra-offset = #'(-0.48 . 0) \once \omit Stem \once \omit Flag <g bes>8 s8 s4 } \\ { g,4 r8 d, } >> | \stemDown c8_([\sf fis,) fis,-._( fis,-.]) | << { \once \override NoteHead.extra-offset = #'(-0.48 . 0) \once \omit Stem \once \omit Flag <g bes>8 s8 s4 } \\ { g,4 r8 d, } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff = "up" { \global \upper }
 \new Staff = "down" { \clef bass \global \lower }
>> }
