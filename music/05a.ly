\version "2.24.4"
\include "common.ily"
leadIn = { }
settings = { \startSong \partial 4 }
firstViolin = \absolute {
 c'4\f | a( c') f' |
 e'32([ f' g'8.)] e'32[( f' g'8.)] g'8[( e')] |
 f'4( a') c'' | cis''2\fz^\markup { "C♯?" } a'4-.( |
 d''4 f'') a''-. | b'32([ c''! d''8.)] d''32[( e'' f''8.)] f''8[( e'')] |
 e''8([ d'') d''( c'') c''( b')] | c''4 r4 \bar ":|."
}
secondViolin = \absolute {
 r4 | f'\f r c' | bes r bes | a r a' | g'2\fz g'4-. |
 f'-. r f'(~ | f' d' c') | a'( g' f') | e' r
}
violaPart = \absolute {
 r4 | a\f r a | g r g | a r a | a2\fz cis'4-. |
 d'-. r d'(~ | d' b c') | f'( e' d') | c' r
}
celloPart = \absolute {
 r4 | f\f r f | c r c | f r f | e2\fz e4-. |
 d-. r d-. | g2( a4) | f( g-.) g-. | c r
}
\include "quartet.ily"
