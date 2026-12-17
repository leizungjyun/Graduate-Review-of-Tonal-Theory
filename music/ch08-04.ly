\version "2.24.4"
\include "common.ily"
\paper { indent = 0 }
global = { \key d \major \time 6/8 \omit Staff.TimeSignature }
\score { \new StaffGroup <<
 \new Staff { \global
 g'32([ fis') e'-. d'-.] cis'([ d') e'-. fis'-.] g'([ a') b' cis''] d''([ e'') fis'' g''] gis''([ a'') gis''( a'')] ais''([ b'') ais''( b'')] |
 a''!([ b'') a''-. b''-.] cis'''[ d''' e''' fis'''] g'''([ fis''') g'''-. e'''-.] d'''4\fermata }
 \new Staff { \global d'2.(^"arco" | fis'4 cis''8) d''4\fermata }
 \new Staff { \clef alto \global fis8(^"arco" a b) a( fis' g') | d'4( a'16 g') fis'4\fermata }
 \new Staff { \clef bass \global d4(^"arco" b,8 fis,4) g,8( | a,4) a8 b4\fermata }
>> }
