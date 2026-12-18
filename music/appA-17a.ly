\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 340\pt }
global = { \time 3/4 \partial 4 }
\score { \new StaffGroup <<
 \new Staff { \global \clef treble c''4\f | b'( c'') e'' | g'2( c''4) | d'2( a'4) | g4. a'8([ g' f']) | f'4( e') }
 \new Staff { \global \clef treble r4 | R2. | e'4-.\f e'-. r | a-. a-. r | g2.~ | g4 r }
 \new Staff { \global \clef alto r4 | R2. | c'4-.\f c'-. r | f f r | d2 d'4~ | d' c' }
 \new Staff { \global \clef bass r4 | R2. | c'4-. c'-. r | f-. f-. r | b, b, b, | c2 }
>> }
