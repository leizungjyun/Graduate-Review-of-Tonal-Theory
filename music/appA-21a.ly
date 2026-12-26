\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 430\pt }
global = { \time 2/2 \key a \major  }
\score { \new StaffGroup <<
 \new Staff { \global \clef treble \acciaccatura a'8 a''1\f | \acciaccatura a'8 cis'''1 | \acciaccatura e''8 e'''2. \tuplet 3/2 { d'''8([ b'' gis'']) } | a''4 r r2 | fis''4.(\fz d''16[ b'] gis'8)-. r r4 }
 \new Staff { \global \clef treble \grace s8 r4 \grace { d''16([ cis'' b']) } cis''4-.\f e''-. cis''-. | r \grace { b'16([ a' gis'] } a'4)-. cis''-. a'-. | r \grace { a'16([ gis' fis'] } gis'4)-. b'-. d''-. | cis''-. cis'_( d' e') | <a fis'>2(\fz <b gis'>8) r r4 }
 \new Staff { \global \clef alto \grace s8 r4 \grace { b'16([ a' gis']) } a'4-.\f cis''-. a'-. | r \grace { d'16([ cis' b] } cis'4)-. e'-. cis'-. | r \grace { cis'16([ b a] } b4)-. d'-. b-. | cis'-. a( b cis') | d'2(\fz b8) r r4 }
 \new Staff { \global \clef bass \grace s8 a,2\f r | a, r | e, r | a, r | d,2^(\fz d8) r r4 }
>> }
