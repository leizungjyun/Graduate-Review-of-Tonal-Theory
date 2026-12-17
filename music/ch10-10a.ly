\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 317\pt }
global = { \key e \minor \time 3/4 }
upper = \absolute { r4 << { e''4. b'8 | c''4 d''4. d''8 | b'4 c''4. c''8 | a'4 b' b'8. fis'16 | g'2. } \\ { g'4. g'8 | a'4 fis'4. fis'8 | g'4 e'4. e'8 | fis'4 dis' dis' | e'2. } >> \bar "||"  }
lower = \absolute { e4 e'4. e'8 | a4 d'4. d'8 | g4 c'4. c'8 | fis4 b b | e2. }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #15 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
