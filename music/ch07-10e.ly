\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 460\pt }
global = { \key a \major \omit Staff.TimeSignature \set Score.currentBarNumber = #9 }
\score { \new StaffGroup <<
 \new Staff { \global a'4\f e'2 cis''8([ a']) | b'4 e'2 d''8([ b']) |
 cis''2 \acciaccatura e''8 d''4 \acciaccatura cis''8 b'4 |
 a'2( gis'4) r | a'4( e'') \acciaccatura d''8 cis''4 b'8([ a']) |
 gis'([ fis']) fis''4 e''2 | b'4. d''8 cis''([ b']) a'([ gis']) | a'4 r r2 }
 \new Staff { \global e'8[\f e' e' e'] e'[ e' e' e'] | e'[ e' e' e'] e'[ e' e' e'] |
 e'[ e' e' e'] fis'[ fis' d' d'] | cis'[ cis' cis' cis'] b[ b b b] |
 a[ cis' e' e'] e'[ e' e' e'] | d'[ d' d' d'] cis'[ cis' cis' cis'] |
 fis'[ fis' fis' fis'] e'([ d']) cis'([ b]) | cis'4 r r2 }
 \new Staff { \clef alto \global cis'8[\f cis' cis' cis'] cis'[ cis' cis' cis'] |
 d'[ d' d' d'] b[ b b b] | a[ a a a] a[ a fis' fis'] |
 e'[ e' e' e'] e'[ e' e' e'] | e'[ cis' a a] a[ a a a] |
 a[ a a a] a[ a a a] | d'[ d' d' d'] e'[ e e e] | e4 r r2 }
 \new Staff { \clef bass \global a8[\f a a a] a[ a a a] | gis[ gis gis gis] gis[ gis gis gis] |
 a[ a a a] d[ d d d] | e[ e e e] e[ e d d] |
 cis[ cis cis cis] cis[ cis cis cis] | d[ d d d] a,[ a, a, a,] |
 d[ d d d] e[ e e e] | a,4 r r2 }
>> }
