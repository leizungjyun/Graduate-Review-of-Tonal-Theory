\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 364\pt }
global = { \key a \major \time 6/8 }
upper = \absolute { cis''8.([\p d''16 cis''8)] e''4 e''8 | b'8.([ cis''16 b'8)] d''4 d''8 |
 a'4 a'8 b'4 b'8 | cis''4 << { \parenthesize e''16([ d'']) \parenthesize cis''4( b'8) } \\ { b'8_\markup\italic "(sf)" a'4\p gis'8 } >> }
lower = \absolute { << { e'4 e'8 e'4 e'8 | e'4 e'8 e'4 e'8 | e'4 e'8 e'4 e'8 | e'4 s8 s4. } \\ { a8.[ b16 a8] cis'4 cis'8 | gis8.[ a16 gis8] b4 b8 | fis4 fis8 gis4 gis8 | a4 d8 e4. } >> }
\score { \new PianoStaff \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #13 } <<
 \new Staff { \global \upper }
 \new Staff { \clef bass \global \lower }
>> }
