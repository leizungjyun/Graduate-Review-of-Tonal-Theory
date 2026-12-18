\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 527\pt }
global = { \key bes \major \time 3/4 \partial 4 }
\score { \new StaffGroup <<
 \new Staff { \global \clef treble a''8([\f bes'']) | f''4-. r a''8([ bes'']) | f''([ d''' c''' bes'' a'' g'']) | f''4-. f''8([ d'') es''( g'']) | f''4-. r a'8([\mf bes']) | f'4 d''( b'!) | c''8([\< b'!) d''( c'') es''( d''])\! }
 \new Staff { \global \clef treble r4 | d'4-.\f d'-. r | d'-. d'-. es'-. | d'-. d'8[ f' g' es'] | d'4-. r r | f'2(\mf as'!4) | g'4 r r }
 \new Staff { \global \clef alto r4 | f'4-.\f f'-. r | bes-. bes-. bes-. | bes-. bes-. bes-. | bes-. r r | bes2(\mf f'4) | es'4 r r }
 \new Staff { \global \clef bass r4 | bes,4-.\f bes,-. r | bes,-. bes,-. bes,-. | bes,-. bes,-. bes,-. | bes,-. r r | d2.\mf | es4 r r }
>> }
