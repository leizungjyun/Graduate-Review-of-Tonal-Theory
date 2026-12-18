\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 467\pt }
global = { \omit Score.BarNumber \key e \major \time 6/8 }
upper = \absolute { e''4(\p fis''8) gis''8.([ fis''16 e''8]) | a''4( gis''16.[ fis''32]) \set tieWaitForNote = ##t fis''4~ r8 |
 fis''4( gis''8) a''8.([ gis''16 fis''8]) | b''8.([ bis''16 cis''' a'']) gis''8 r16 a''16([ b''! bis'']) | \break
 cis'''16([ bis'' cis''' b''! a'' gis'']) fis''([ eis'' fis'' gis'' a'' fis'']) |
 b''([ ais'' b'' a''! gis'' fis'']) e''([ fis'' gis'' a'' ais'' b'']~) |
 b''8([ a'' gis'']) \grace { cis''32([ fis'' a'']) } cis'''8.([ a''16 fis''8]) |
 e''8\([ gis'' \grace { a''32_([ gis'' fis'' gis'']) } b''8~]\) b''[ a'' fis''] | e''4. }
\score { \new Staff { \global \upper } }
