\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 316\pt }
global = { \time 2/2 \key a \major \omit Staff.TimeSignature }
\score { \new StaffGroup <<
 \new Staff { \global \clef treble \acciaccatura gis'8 e''1\f | \acciaccatura gis'8 gis''1 | \acciaccatura b'8 b''2~ b''4 a''16([ fis'' dis'' b']) | a'2. }
 \new Staff { \global \clef treble \grace s8 e'4\f \grace { a'16([ gis' fis'] } gis'4)-. b'-. gis'-. | r \grace { fis'16([ e' dis'] } e'4)-. gis'-. e'-. | r \grace { gis'16([ fis' e'] } fis'4)-. a'-. fis'-. | r4 }
 \new Staff { \global \clef alto \grace s8 e'4-.\f \grace { fis'16([ e' dis'] } e'4)-. gis'-. e'-. | r \grace { a16([ gis fis] } gis4)-. b-. gis-. | r \grace { e'16([ dis' cis'] } dis'!4)-. fis'-. dis'-. | r4 }
 \new Staff { \global \clef bass \grace s8 e2\f r4 e, | e r r e, | dis,2 r4 dis, | dis!2 }
>> }
