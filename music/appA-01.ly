\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 512\pt }
global = { \time 2/2 }
\score { \new StaffGroup <<
 \new Staff { \global \clef treble c''2\p \acciaccatura e''8 d''8([ c'' d'' e'']) | c''4 r r2 | e''4-. e''-. \acciaccatura g''8 f''4 e''8([ f'']) | g''2( e''4) r | c'''4-. c'''-. \acciaccatura d'''8 c'''4 b''8([ a'']) | g''2( f''4) e''-. | d''-. d''-. \acciaccatura f''8 e''8([ d'' e'' f'']) | d''4 r r2 }
 \new Staff { \global \clef treble e'4\p r f' r | e' r r2 | c''4-. c''-. \acciaccatura e''8 d''4 c''8([ d'']) | e''2( c''4) r | a''4-. a''-. \acciaccatura b''8 a''4 g''8([ f'']) | e''2( d''4) c''-. | b'-. b'-. \acciaccatura d''8 c''8([ b' c'' d'']) | b'4 r r2 }
 \new Staff { \global \clef alto << { g'4 r d' r | e' e'-. g'-. c''-. | e'' r r2 | r4 c'-. e'-. g'-. | c''-. c''-. \acciaccatura d''8 c''4 b'8([ a']) | g'4-. e'( f') g'-.  } \\ { c'4\p r b r | c c-. e-. g-. | c'' s2. | s4 e-. c'-. e'-. | a'-. a'-. \acciaccatura b'8 a'4 g'8([ f']) | e'4-. c'( d') e'-.  } >> | f'2( e'4) c'-. | g'4 r r2 }
 \new Staff { \global \clef bass c4\p r g, r | c4 r r2 | c4 r r2 | c4 r r2 | f'1(_\markup \italic "dolce" | e'4) r r2 | g,1~ | g,4 r r2 }
 \new Staff { \global \clef bass c4\p r g, r | c4 r r2 | c4 r r2 | c4 r r2 | c4 r r2 | c4 r r2 | g,1~ | g,4 r r2 }
>> }
