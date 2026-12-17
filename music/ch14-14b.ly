\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 460\pt }
global = { \key es \major \time 2/4 \omit Staff.TimeSignature }
\score { \new PianoStaff <<
 \new Staff { \global \clef treble r16 bes' d''[ es''] bes''[ ges'' f'' es''] | r16 cis'' dis''[ e''!] cis'''[ b''! ais'' e''] | g''![ fis'' e''! cis''] e''[ c'' gis' eis'] | fis'4 fis'8[ fis'] | fis' r r4 \bar "||"  }
 \new Staff { \global \clef treble <bes bes'>4. r8 | <cis' e'! ais'>2~ | <cis' e' ais'>2 | <cis' e'! ais'>4 <cis' e' ais'>8[ <cis' e' ais'>] | <d' b'!> r r4 }
 \new Staff { \global \clef bass <ges, es>4. r8 | fis,2~ | fis,2 | <fis, fis>4 <fis, fis>8[ <fis, fis>] | <b,! fis> r r4 }
>> }
