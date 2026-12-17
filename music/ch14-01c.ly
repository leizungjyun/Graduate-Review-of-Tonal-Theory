\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 451\pt }
global = { \key g \minor \time 3/8 \omit Staff.TimeSignature  }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \autoBeamOff d''4 r16 d'' | d''4 c''16 bes' | es''([ c'']) as'8. as'16 | g'16([ a'!]) bes'([ a']) bes'([ g']) | d''4.~ | d''8 r8. d''16 | d''4 c''16 bes' | a'([ d'']) a'8. d''16 }
 \addlyrics { gehn, da -- mit sei -- ne Trä -- nen die Men -- schen nicht seh’n; da hal -- ten die Eng -- lein die }
 \addlyrics { \override LyricText.font-shape = #'italic So that \skip 1 her tears \skip 1 \skip 1 \skip 1 Men "do not" "see;" \skip 1 \skip 1 \skip 1 Then \skip 1 angels }
 \new PianoStaff <<
 \new Staff { \global r8 <bes d' f'>4 | r8 <bes g'>4 | r8 <c' es' as'>4 | r8 <bes e'! g'>4 | r8 <a fis'>4 | r8 <a fis'>4 | r8 <bes g'>4 | r8 <a fis'>4 }
 \new Staff { \clef bass \global bes,4. | <g, d>4. | <c, c>4. | <cis, cis>4. | <d, d>4. | <d, d>4. | <g, d>4. | <g, d>4. }
 >>
>> }
