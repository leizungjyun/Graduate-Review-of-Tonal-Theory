\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 454\pt }
global = { \key f \major \time 2/4 \omit Staff.TimeSignature }
\score { <<
 \new StaffGroup <<
 \new Staff << \new Voice = "top" { \voiceOne \global \autoBeamOff \omit TupletBracket \tuplet 3/2 { c''8( a' c'') } \tuplet 3/2 { bes'( a' g') } | c''2~ | c''8 r r4 | R2*2 }
 \new Voice { \voiceTwo \global \autoBeamOff \omit TupletNumber \omit TupletBracket \tuplet 3/2 { a'8 f' a' } \tuplet 3/2 { g' f' e' } | a'2~ | a'8 s s4 | s2*2 } >>
 \new Lyrics \lyricsto "top" { \set ignoreMelismata = ##t \skip 1 sen -- "za in" du -- gio -- cor -- riam. }
 \new Lyrics \lyricsto "top" { \set ignoreMelismata = ##t \override LyricText.font-shape = #'italic \skip 1 and good holiday \skip 1 \skip 1 cheer }
 \new Staff { \global \autoBeamOff \clef bass \omit TupletNumber \omit TupletBracket \tuplet 3/2 { f8 c c } \tuplet 3/2 { c c c } | c2~ | c8 r r4 | R2*2 \clef treble }
 >>
 \new PianoStaff <<
 \new Staff { \global r8 <a c' f'> r <bes c' e'> | r <f' a'>-. <a' c''>4->~ |
\tuplet 3/2 { <a' c''>8[ <f' a'> <a' c''>] } \tuplet 3/2 { <g' bes'>[ <f' a'> <c' g'>] } |
<a f'>8 <a f'>[\p <a f'>] r | r8 <a c' f'>[ <a c' f'>] r }
 \new Staff { \clef bass \global <c, c>8 r <c, c> r | <c, c> <f a c'>-.[ <a c' f'>-.] <c, c> |
<c, c>[ <a c' f'>] <c, c>[ <bes c' e'>] | <f, f>8 r r <c, c> | <f, f>8 r r <c, c> }
 >>
>> }
