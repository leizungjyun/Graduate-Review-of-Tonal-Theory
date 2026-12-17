\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 453\pt }
global = { \key a \major \time 3/4  }
\score { \new StaffGroup \with { \override StaffGrouper.staff-staff-spacing.basic-distance = #11 } <<
 \new Staff { \global \tempo "Largo" b'4 e'4. e''8 | dis''4. cis''8 b'4 | cis''8([ b') a'( b') gis'( a')] | fis'4. e'16([ fis'] e'4) |
b'4 e''4. gis''8 | fis''4. fis''8[ gis'' ais''] | b''([ cis'']) cis''4. b'8 | b'2. \bar ":|."  }
 \new Staff { \global gis'4 b'4. gis''8 | fis''4. e''8 dis''4 | e''8([ dis'') cis''( dis'') e''( e')] | dis'4. b'8 gis'4 |
gis'4 b'4. b'8 | b'2. | b'4 b'4. ais'8 | b'2. }
 \new Staff { \global \clef bass e4 gis e | b2 b,4 | a, a e | b,2 e,4 | e gis e | dis2 cis4 | b, fis2 | b,2. }
>> }
