\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 413\pt }
global = { \key d \major \time 3/4 \partial 4 }
\score { \new StaffGroup <<
 \new Staff { \global a''8.[ a''16-.] | a''2 \acciaccatura d''8 d'''4~\fz |
 d'''4 cis'''16([ b''8.]) ais''16([ b''8.]) |
 a''32([ g''16.]) r8 fis''32([ e''16.]) r8 d''32([ cis''16.]) r8 |
 b'32([ a'16.]) r8 g'32([ fis'16.]) r8 e'32([ d'16.]) r8 }
 \new Staff { \global a'8-.\f r | fis'-. r d'-. r a4( | b) r r | cis' r r | d' r r }
 \new Staff { \clef alto \global fis'8-.\f r | d'-. r a-. r fis4( | g) r r | g r r | fis r r }
 \new Staff { \clef bass \global r4 | d-.\f r r | g,-. r r | a,-. r r | d r r }
>> }
