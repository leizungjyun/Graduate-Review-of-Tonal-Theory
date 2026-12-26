\version "2.24.4"
\include "common.ily"
leadIn = { }
settings = { \time 3/4 \key a \major }
firstViolin = \absolute {
 cis''2._\markup\italic "mezza voce" | \acciaccatura e''8 d''4( cis'' d'') |
 e''2.( | e''4) gis''-.( a''-.) | e''2. | \acciaccatura e''8 d''4( cis'' d'') |
 cis''2.( | cis''4) dis''-.( e''-.) | e''2.( | e''4)^"70" fis''-. gis''-. |
}
secondViolin = \absolute {
 cis'2.\p | \acciaccatura e'8 d'4( cis' d') | e'-. e'-. e'-. | e'-. r r |
 fis'2.( | gis'2.) | a'4-. e'-. e'-. | e'-. r r | e'-. e'-. e'-. | e'-. r r |
}
violaPart = \absolute {
 a2.\p | \acciaccatura cis'8 b4( a b) | cis'-. cis'-. cis'-. | cis'-. r r |
 d'2.( | b2.) | cis'4-. cis'-. cis'-. | cis'-. r r | b-. b-. b-. | b-. r r |
}
celloPart = \absolute {
 a,4-.\p a,-. a,-. | \repeat unfold 2 { a,-. a,-. a,-. | } a,-. r r |
 a,-. a-. a-. | a-. a-. a-. | a-. a-. a-. | a-. r r | gis-. gis-. gis-. | gis-. r r |
}
\include "quartet.ily"
