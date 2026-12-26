\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 456\pt }
global = { \key f \major \time 2/4 \omit Staff.TimeSignature }
\score { <<
 \new StaffGroup <<
 \new Staff << \new Voice = "top" { \voiceOne \global \autoBeamOff r8 bes'( g' bes' | c''8. c''16 c''4) | r8 bes'( g' bes' | c''4 c''8) c'' | f''2~^\> | f''2\! }
 \new Voice { \voiceTwo \global \autoBeamOff s8 f' f' f' | e'!8. e'16 e'4 | s8 f' f' f' | e'4 e'8 c'' | a'!2~ | a'2 } >>
 \new Lyrics \with { \override LyricSpace.minimum-distance = #0.7 } \lyricsto "top" { \set ignoreMelismata = ##t o -- ve ci_a -- spet -- ta -- no i no -- stri spo -- si, an -- diam; }
 \new Lyrics \with { \override LyricSpace.minimum-distance = #0.7 } \lyricsto "top" { \set ignoreMelismata = ##t \override LyricText.font-shape = #'italic We’ll \skip 1 soon be there \skip 1 again, \skip 1 Our men await, so come }
 \new Staff { \global \autoBeamOff r8 des'( des' des' | c'8. c'16 c'4) | r8 des'( des' des' | c'4 c'8) c'' | f'2~ | f'2 }
 >>
 \new PianoStaff <<
 \new Staff { \global << { r8 bes'([ g' bes'] | c''2) | r8 bes'([ g' bes'] | c''4.) c''8 } \\ { s8 <f' g'>4 <f' g'>8 | r <e'! g'>4 <e' g'>8 | s8 <f' g'>4 <f' g'>8 | r <e' g'>4 <e' g' bes'>8-> } >> | << { f''4^> s8 } \\ { <f' a' c''>8 <a c' f'>[ <a c' f'>] } >> r | r <a c' f'>[ <a c' f'>] }
 \new Staff { \clef bass \global des'2( | c') | des'( | c'4.) <c c'>8-> | <f, f>8^> r r <c, c> | <f, f> r r }
 >>
>> }
