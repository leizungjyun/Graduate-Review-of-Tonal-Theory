\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 313\pt }
global = { \key g \major \omit Staff.TimeSignature }
upper = \absolute { << { b'2 c'' | cis'' d'' \bar "||" b'2 c'' | cis'' d'' } \\ { g'2 g' | g'~ g'4 fis' \bar "||" g'2 g' | g'~ g'4 fis' } >> \bar "||"  }
lower = \absolute { << { d'2 c' | bes~ bes4 a | d'2 c' | ais b4 a! } \\ { g2 e | es d | g e | es d } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #12 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
