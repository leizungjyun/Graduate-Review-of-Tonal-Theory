\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 455\pt }
global = { \key es \major \time 2/4  }
\score { \new PianoStaff <<
 \new Staff { \global \clef treble r4 r16 f' a'! [bes'] | r16 cis'' d''[ e''!] g''[ f'' d'' bes'] | r4 r16 f' a'! [bes'] | r16 cis'' d''[ e''!] g''[ f'' d'' bes'] | r16 bes' d''[ es''!] bes''[ g'' f'' es''] }
 \new Staff { \global \clef treble <d' bes'>2~ | <d' bes'>8 r r4 | <bes bes'>2~ | <bes bes'>8 r r4 | <bes bes'>4. r8 }
 \new Staff { \global \clef bass <bes, f>2~ | <bes, f>8 r r4 | <as, f>2~ | <as, f>8 r r4 | <g, es>4. r8 }
>> }
