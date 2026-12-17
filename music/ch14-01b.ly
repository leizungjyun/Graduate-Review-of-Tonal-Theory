\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 447\pt }
global = { \key g \minor \time 3/8 \omit Staff.TimeSignature  }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \autoBeamOff d''4 c''16 bes' | as'16([ es'']) as'8. g'16 | fis'16([ a'! d'' c'']) bes'([ a']) | g'4 r16 d'' | d''4 es''16 f'' | es''([ d'']) c''8. bes'16 | a'8.([ es''16]) d''([ cis'']) }
 \addlyrics { wel -- ken die Li -- lien auf je -- dem Beet; da muss in die Wolk -- en der Voll -- mond }
 \addlyrics { \override LyricText.font-shape = #'italic There wilt the lilies \skip 1 \skip 1 in every "bed;" Then \skip 1 into the clouds \skip 1 must "the full" "moon go," }
 \new PianoStaff <<
 \new Staff { \global r8 <bes g'>4 | r8 <as es' as'>4 | r8 <a! fis'>4 | r8 <bes g'>4 | r8 <b! f' g'>4\> | r8\! <c' es' g'>4 | r8 <a es' f'>4 }
 \new Staff { \clef bass \global <g, d>4. | <c, c>4. | <d, d>4. | <g, d>4. | <g, d>4. | <c, c>4. | f,4. }
 >>
>> }
