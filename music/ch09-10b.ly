\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 455\pt }
global = { \key g \major \omit Staff.TimeSignature }
\score { \new StaffGroup <<
 \new Staff { \clef treble \global c''4( b') a'( b'8^\turn[ g']) | d''2 a'4( b' | a'8[ fis'] d'4) c''( b' | a'8[ fis'] d'4) d''( c'' | b'4.) b'8 cis''4 cis''8([ d'']) | d''2\fermata g''4.(\fz fis''8 | fis''8[ e''] d''4) e''4.(\fz d''8) }
 \new Staff { \clef treble \global fis'4( g') e'2( | d') fis'4( g' | fis') r fis'( g' | fis') r b'( a' | g'2.) g'8([ fis']) | fis'2\fermata <g g'>4.\fz g'8 | g'8.([ a'16]) b'4 c''4.(\fz b'8) }
 \new Staff { \clef alto \global a4( b e' g) | fis2 d'4 d' | d' r a( g8[ b]) | d'4 r d'( e'8[ fis']) | g'4 g e' e'8([ d']) | d'2\fermata <g d'>\fz | e'8.([ fis'16]) g'4 g'4.\fz g'8 }
 \new Staff { \clef bass \global d4( g c cis) | d2 d4 d | d r d d | d r b,( c8[ d]) | e2 a,4 a, | d2\fermata b4.\fz b8 | c'4 g c4.\fz g8 }
>> }
