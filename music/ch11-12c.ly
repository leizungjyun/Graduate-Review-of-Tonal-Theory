\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 481\pt }
global = { \key d \major \omit Staff.TimeSignature \autoBeamOff }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.85 } }
\score { <<
 \new Staff { \global
g'4 \tuplet 3/2 { g'8([ a']) ais' } b'4 cis''8 dis'' |
e''4(~^\markup \italic "ritard." \tuplet 3/2 { e''8[ fis'']) g'' } g''4. g''8 |
fis''4. cis''8 d''8( b'4) b'8 |
a'4 e'8 e' fis'4 }
 \addlyrics { zie -- ren dies Buch wie ’nen Tod -- ten -- schrein, und sar -- gen mei -- ne Lie -- der hin -- ein. }
 \new PianoStaff <<
 \new Staff { \global
<e' g'>4(-. <e' g'>-. <fis' b'>-. <dis' fis' b'>-.) |
<e' g' b'>(-. <g' b' e''>-.) <g' a' e'' g''>2(\< |
<fis' d'' fis''>4)\! <g' cis'' e''>-. <d' a' d''>-.\> <d' b'>-.\! |
<< { a'2^~ a'4 } \\ { d'4-> \tuplet 3/2 { cis'8[ d' e'] } d'4 } >> }
 \new Staff { \clef bass \global
<e b>4(-. <e b>-. <dis b>-. <a, b,! b>-.) |
<g, e>(-. <e, e>-.) <cis, a, e>2( |
<d, a, d>4) <e, a,>-. <fis, d>-. <gis, f!>^. |
<< { e4~-> \once \override TupletNumber.extra-offset = #'(1.6 . 0) \tuplet 3/2 { e8[ fis! g] } fis4 } \\ { a,2 d4 } >> }
 >>
>> }
