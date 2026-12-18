\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 458\pt }
global = { \time 2/4 \key as \major }
\score { \new StaffGroup <<
 \new Staff { \global \clef treble as'4\pp_\markup \italic "dolce" as'8.([ bes'16]) | as'4( g'8)[ es'] | c''4 c''8.([ des''16]) | c''4( bes') | es''4 es''8.([ f''16]) | es''8([ d''! c'' bes']) | as'4\> c''8.([ bes'16])\! | as'4( g'8) }
 \new Staff { \global \clef treble c'4\pp_\markup \italic "dolce" c'8.([ des'16]) | c'4( bes8) r | as'4 as'8.([ bes'16]) | as'4( g') | as'4 as' | as'( g'8[ f']) | es'4\> f'\! | f'4( es'8) }
 \new Staff { \global \clef alto r4 es'\pp | es' r | es' f' | es'2 | es'4 es' | f'( es'8[ d'!]) | c'4\> f8.([ bes16])\! | bes4. }
 \new Staff { \global \clef bass r4 as,\pp | es r | as f8.([ des16]) | es4.( des8) | c4 ces | bes,4. bes,8 | c!4\> d!\! | es4. }
>> }
