\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 505\pt }
global = { \key d \major \omit Staff.TimeSignature \autoBeamOff }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.85 } }
\score { <<
 \new Staff { \global
fis'4 \tuplet 3/2 { fis'8([ g']) gis' } a'4( b'8) cis'' |
d''4 d''8 d'' fis''4. e''8 |
d''4 \tuplet 3/2 { ais'8([ b']) cis'' } b'4 fis'8 fis' |
g'4(~^\markup \italic "ritard." \tuplet 3/2 { g'8[ a']) b' } fis' b'([ ais']) a'! }
 \addlyrics { Myr -- then und Ro -- sen, lieb -- lich und hold, mit duft -- ’gen Zy -- pres -- sen und Flit -- ter -- gold, möcht’ ich }
 \new PianoStaff <<
 \new Staff { \global
<d' fis'>4(-. <d' fis'>-. <e' a'>-. <e' a'>-.) |
<d' b' d''>_(-. <d' b' d''>-.) <fis' cis'' fis''>2^>^( _\( |
<d' b' d''>4)\) <e' fis' ais' cis''> <fis' b'> <b fis' a'!> |
<< { g'4 \tuplet 3/2 { g'8[ a' b'] } } \\ { e'4 e' } >>
<dis' fis'>8 <dis' b'>([ <e' ais'> <fis' a'!>]) }
 \new Staff { \clef bass \global
<d a>4(-. <d a>-. <cis a>-. <cis a>-.) |
<b, fis b>(-. <b, fis b>-.) <ais, fis cis'>2_( |
<b, fis>4) <cis fis> <d fis> <dis b> |
<< { b4 \tuplet 3/2 { g8[ a b] } } \\ { e2 } >>
<a, fis b>8 b,([ cis dis]) }
 >>
>> }
