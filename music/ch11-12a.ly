\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 472\pt }
global = { \key d \major  }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.85 } }
\score { <<
 \new Staff { \global R1*3 | r2 r4 r8 a' }
 \addlyrics { Mit }
 \new PianoStaff <<
 \new Staff { \global
<d' fis'>4 \tuplet 3/2 { <d' fis'>8[ g' gis'] } <e' a'>4 \tuplet 3/2 { <e' a'>8[ b' cis''] } |
<d' b' d''>4 \tuplet 3/2 { <b' d''>8[ e'' eis''] } << { fis''4.->( e''8 | <b' d''>4) } \\ { cis''4 fis' fis' } >>
\tuplet 3/2 { <e' ais'>8[ b' cis''] } <fis' b'>4 \tuplet 3/2 { <b fis'>8[\> g' a'!\!] } |
<< { a'4( fis''8[ e''] d''![ cis'' b') <cis' a'>] } \\ { e'8[\< g' \slashedGrace a'8 g' e''\!] g'4. s8 } >> }
 \new Staff { \clef bass \global
<d a>4(-. <a d'>-. <cis a>-. <a e'>-.) |
<b, fis b>4 \tuplet 3/2 { <b d'>8[ e' eis'] } <ais cis' fis'>4 <ais, fis> |
<b, fis> <cis fis> <d fis> dis |
<e b>4 \tuplet 3/2 { dis'8[ e' fis'] } a4. <a, a>8 }
 >>
>> }
