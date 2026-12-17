\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 460\pt }
global = { \key a \major }
upper = \absolute { << { e''2(\p cis'' | b' a') | b'4( cis'' d'' b') | gis'2( a') | fis'4( a' e' a') | e'2^\markup \italic "(sus)" d'4.( cis'16 d') | cis'4 } \\ { cis''2( a' | d' cis') | d'4( e' fis' d') | b2( a)~ | a4 r a r | r8 a[ a a] r b[ b b] | s4 } >> \bar "|." }
lower = \absolute { << { cis2( e | gis a) | fis4( e d fis) | d'2( cis') | d'4 s cis' s | r8 fis[ fis fis] r gis[ gis gis] | a4 } \\ { a,2( cis | e fis) | d4( cis b, d) | e2( fis) | d4 r cis r | r8 b,[ b, b,] r e[ e e] | a,4 } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
