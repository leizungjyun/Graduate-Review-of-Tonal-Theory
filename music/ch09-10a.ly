\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 430\pt }
global = { \key g \major \partial 2 }
\score { \new StaffGroup <<
 \new Staff { \clef treble \global g'4.(_\markup { \dynamic p \italic "dolce." } a'8 | b'4 a' c'' b') | a'8([ fis'] g'4) e''( d'' | c'' b') a'( b'8^\turn[ g']) | d''2 g'4.( a'8 | b'4 a' c'' b') | a'8([ fis'] g'4) e''( d'') }
 \new Staff { \clef treble \global b4.(_\markup { \dynamic p \italic "dolce." } d'8 | g'4 fis' a' g') | c'( b) c''( b' | fis' g') e'2( | d') b4.( d'8 | g'4 fis' a' g') | c'( b) c''( b') }
 \new Staff { \clef alto \global g4_\markup { \dynamic p \italic "dolce." } r | r2 d'4(-. d'-.) | fis8([ a] g4) r2 | a4( b e' g) | fis2( g4) r | r2 d'4(-. d'-.) | fis8([ a] g4) r2 }
 \new Staff { \clef bass \global g4_\markup { \dynamic p \italic "dolce." } r | r2 fis4( g) | d g, r2 | d4( g c cis) | d2( g4) r | r2 fis4( g) | d g, r2 }
>> }
