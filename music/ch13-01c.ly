\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 455\pt }
global = { \key f \major \time 2/4 \omit Staff.TimeSignature }
\score { <<
 \new StaffGroup <<
 \new Staff << \new Voice = "top" { \voiceOne \global \autoBeamOff r4 r8 c''8^\p | c''^\markup \italic "a tempo" c'' r c'' | des'' des'' r des'' | es''2(-> | c''4.) r8 }
 \new Voice { \voiceTwo \global \autoBeamOff s4. as'8 | as' as' s as' | as' as' s as' | g'2( | as'4.->) s8 } >>
 \new Lyrics \lyricsto "top" { \set ignoreMelismata = ##t A ca -- sa, a ca -- sa, a -- mi -- che, }
 \new Lyrics \lyricsto "top" { \set ignoreMelismata = ##t \override LyricText.font-shape = #'italic Good neighbors, \skip 1 we greet \skip 1 you! }
 \new Staff { \global \autoBeamOff r4 r8 f'8-.^\p | f'-. f'-. r f'-. | f'-. f'-. r f'-. | es'2(-> | as'4.) r8 }
 >>
 \new PianoStaff <<
 \new Staff { \global r8 <as c' f'>4-> <as c' f'>8 |
r8\pp^\markup \italic "a tempo"  <f' as' c''>[_\markup \italic "m.s." <f' as' c''> <f' as' c''>] |
r <f' as' des''>[ <f' as' des''> <f' as' des''>] |
r <es' g' bes' es''>[ <es' g' bes' es''> <es' g' bes' es''>] |
r <es' as' c'' es''>4-> <es' as' c'' es''>8 }
 \new Staff { \clef bass \global <f, f>8 r r4 | r8 s4. | r8 s4. | r8 s4. | as2 }
 >>
>> }
