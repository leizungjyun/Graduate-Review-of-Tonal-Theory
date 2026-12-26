\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 504\pt }
global = { \omit Staff.TimeSignature }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.85 } }
\score { <<
 \new Staff { \global \autoBeamOff bes'4. bes'8 a'8. e'16 e'8 e' | f'8 f' r4 r a'8 d'' | c''4. e'8 g'4. b8 | c'8 c' r4 r2 }
 \addlyrics { Nord -- und süd -- li -- ches Ge -- län -- de ruht im Frie -- den sei -- ner Hän -- de. }
 \addlyrics { \override LyricText.font-shape = #'italic North -- ern and south -- \skip 1 ern la -- nds Repose in the peace of His "Hand." \skip 1 }
 \new PianoStaff <<
 \new Staff { \global <bes g' bes'>2-> <cis' e' a'>-> |
<d' f'>8 r <a' e'' a''>\f r <f' d'' f''>\f r <f' a' d''>\f r |
<e' g' c''>2-> <b d'>^> | c'4^> s2. }
 \new Staff { \clef bass \global <g, g>2-> <a, a>^> | <d, d>8 r <cis, cis> r <d, d> r <f, f> r |
<g, g>2-> << { <f g>2 | e4 } \\ { <g,, g,>2-> | <c, g,>4-> } >> s2. }
 >>
>> }
