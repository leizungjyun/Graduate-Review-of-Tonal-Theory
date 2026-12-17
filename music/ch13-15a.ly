\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 447\pt }
global = { \key e \major \omit Staff.TimeSignature }
upper = \absolute { << { gis'2 a' | gis' dis'' | e''1 | dis''2 e'' | e'' e'' | f'' f'' | e''1 } \\ { e'2 dis' | e' a' | gis' g' | a' g' | g' a' | a' g' | g'1 } >> \bar "||"  }
lower = \absolute { << { b2 b | b b | b1 | b2 b | c' c' | d' b | c'1 } \\ { e2 fis | e fis | e1 | fis2 e | c a, | f, g, | c1 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
