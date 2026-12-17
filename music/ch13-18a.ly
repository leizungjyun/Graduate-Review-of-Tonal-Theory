\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 416\pt }
global = { \key d \major \omit Staff.TimeSignature \time 3/4 }
\score { \new StaffGroup <<
 \new Staff { \global \clef treble d'2\f fis'4-. | a'-. r a'\p( | d''-.) <a' e''>-. <a' fis''>-. | <a' e''>-. r r | a2\f cis'4-. | e'-. r e''\p( | g''-.) e''-. cis''-. | d'' r r \bar ":|." \set Staff.printKeyCancellation = ##f \key bes \major s16 }
 \new Staff { \global \clef treble d'2\f fis'4-. | a'-. r r | a'\p-. cis''-. d''-. | cis''-. r r | a2\f cis'4-. | e'-. r r | b'2\p g'4 | fis' r r \bar ":|." \set Staff.printKeyCancellation = ##f \key bes \major s16 }
 \new Staff { \global \clef alto d'2\f fis'4-. | a'-. r r | fis'\p-. e'-. d'-. | a-. r r | a2\f cis'4-. | e'-. r r | e'2\p e'4 | d' r r \bar ":|." \set Staff.printKeyCancellation = ##f \key bes \major s16 }
 \new Staff { \global \clef bass d2\f fis4-. | a-. r r | R2.*2 | a,2\f cis4-. | e-. r r | e\p g a | d r r \bar ":|." \set Staff.printKeyCancellation = ##f \key bes \major s16 }
>> }
