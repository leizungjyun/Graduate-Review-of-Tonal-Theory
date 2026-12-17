\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 455\pt }
global = { \numericTimeSignature \key d \major  }
upper = \absolute { << { fis'4 g' fis'2 | fis'4 g' fis'2 | fis'4 g' a'2 | a'4 a' a'2 \bar "||" g'4 a' g'2 | g'4 a' g'2 | g'4 a' b'2 | b'4 b' b'2 } \\ { d'4 cis' d'2 d'4 e' d'2 d'4 cis' d'2 d'4 e' d'2 e'4 dis' e'2 e'4 fis' e'2 e'4 dis' e'2 e'4 fis' e'2 } >> \bar "||"  }
lower = \absolute { << { a4 a a2 a4 a a2 a4 a a2 d'4 cis' d'2 b4 b b2 b4 b b2 b4 b b2 e'4 dis' e'2 } \\ { d4 a, d2 d4 cis d2 d4 e fis2 fis4 g fis2 e4 b, e2 e4 dis e2 e4 fis g2 g4 a g2 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
