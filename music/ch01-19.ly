\version "2.24.4"
\include "common.ily"
\paper { indent = 0 system-system-spacing.basic-distance = #12 }
\score { \new Staff \absolute {
 \time 2/4 \tempo "Presto"
 c''4.(\p b'8) | a'4.^( gis'8) | a'4.^( b'8) | \slashedGrace d''8 c''4 b' |
 d''4.( c''8) | f''4.( e''8) | d''4.( c''8) | \slashedGrace c''8 b'4 gis'8 e' | \break
 c''4.( b'8) | a'4.( gis'8) | a'4.^( b'8) | \slashedGrace d''8 c''4 b' |
 f''4.( e''8) | d''4.( c''8) | \slashedGrace c''8 b'4 a'8 gis' | a'4
} }
