\version "2.24.4"
\include "common.ily"
\paper { system-system-spacing.basic-distance = #18 ragged-last = ##t }
global = { \startSong }
upper = \absolute {
 \tempo "Allegro"
 f'2(_\markup { "(" \dynamic p ")" } a'4) | c''2(^"texture 1" a'4) | bes'2( g''4) |
 f''8( e'') e''4 r | f''(^"texture 2" a' d'') | g'( c''4. a'8) | \break
 << { f'2._( | g'2.) } \\ { s2. | f'4 e'8(^\trill d' e'4) } >> |
 << { a'4(^"texture 3" bes' d'') | d''8( c'' bes' a' g' f') }
 \\ { f'2.(_\markup\italic "(cresc.)" | f'4) s2 } >> |
 g'4(_\markup { "(" \dynamic f ")" } bes') <bes e'> |
 <a f'>4 r c'''8._\markup { "(" \dynamic p ")" } bes''16 |
 a''4^"texture 4" a'' a''8. g''16 | \break
 f''4 f'' f''( | <e'' g''>) <e'' g''>-. <e'' g''>-. |
 <e'' g''>( <f'' a''>) c'''16( d''' c''' bes'' |
 a''4) a'' a''16( bes'' a'' g'' | f''4) f'' f'' |
 g''( bes'') <bes' e''>( | <a' f''>4)
}
lower = \absolute {
 f8( a c' a c' a | f c' es' c' es' c') |
 f( bes d' bes d' bes) | f( g bes g bes g) |
 <f a>4 r r | R2. |
 f4( a, d) | g,( c4. a,8) | f,4_( d bes,) | a, r d | bes, r c |
 f, r \clef treble <a' c''>8. <g' bes'>16 |
 <f' a'>4 <f' a'> <f' a'>8. <c' g'>16 |
 <a f'>4 <a f'> <a f'> | <c' g'> <c' g'> <c' g'> |
 <c' g'>( <f' a'>) <a' c''>8. <g' bes'>16 |
 <f' a'>4 <f' a'> <f' a'>8. <c' g'>16 |
 <a f'>4 <a f'> <a f'> | <c' g'> r <c' g'>( | f')
}
\include "piano.ily"
