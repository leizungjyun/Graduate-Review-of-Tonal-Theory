\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 414\pt }
global = { \key a \major  }
\score { \new StaffGroup <<
 \new Staff { \clef treble \global a'4\p a r8 a'[ a' a'] | gis'([ a') a' a'] gis'([ a') a' a'] | b'4 b r8 b'[ b' b'] | ais'([ b') b' b'] ais'([ b') b' b'] | cis''4 cis' r8 cis''[ cis'' cis''] }
 \new Staff { \clef treble \global r2 cis'2\p | e'( cis') | fis'( a) | gis( gis') | b'( b) }
 \new Staff { \clef alto \global a2(\p e) | cis( fis) | d( dis) | e1~ | e2( eis) }
 \new Staff { \clef bass \global a,1\p | cis2( fis) | d( dis) | e1~ | e2( eis) }
>> }
