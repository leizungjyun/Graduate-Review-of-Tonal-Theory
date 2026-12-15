\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 292\pt }
global = { \key b \major \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { e'2 \bar "|" e'2 \bar "|" s2 \bar "|" dis'2 \bar "||"  }
lower = \absolute { << { b2 ais s b } \\ { cis,2 fis, s b,, } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
