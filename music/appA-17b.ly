\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 387\pt }
global = { \time 3/4 \partial 4 }
\score { \new StaffGroup <<
 \new Staff { \global \clef treble e'4\p | c''2( a'4) | f'2( d'4) | b4 c'8([ d' e' f']) | c'4( a) e'( | c''2) a'4( | f'2) e'4 | dis'4( dis'8[ e' fis' dis']) | e'4 r \bar ":|."  }
 \new Staff { \global \clef treble r4 | R2.*2 | gis2.(\p | a4) r r | R2.*2 | a2.( | gis4) r }
 \new Staff { \global \clef alto r4 | R2.*2 | e2.~\p | e4 r r | R2.*2 | fis2.( | e4) r }
 \new Staff { \global \clef bass r4 | R2.*2 | e2.(\p | a,4) r r | R2.*2 | b,2.( | e,4) r }
>> }
