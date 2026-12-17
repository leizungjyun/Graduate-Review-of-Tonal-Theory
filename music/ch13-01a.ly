\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 473\pt }
global = { \key f \major \time 2/4 \omit Staff.TimeSignature }
\score { <<
 \new StaffGroup <<
 \new Staff << \new Voice = "top" { \voiceOne \global \autoBeamOff f''2^ \> | r8\! f''( e'' c'' | d''4. d''8) | e''8 e'' \acciaccatura g''8 f'' e'' | d''( a') c''4\laissezVibrer }
 \new Voice { \voiceTwo \global \autoBeamOff a'2 | s8 a' a' a' | a'4. a'8 | a' a' a' a' | a'~ a' a'4\laissezVibrer } >>
 \new Lyrics \lyricsto "top" { \set ignoreMelismata = ##t \skip 1 Or che le -- ti -- zia ras -- se -- re -- na gli_a -- ni -- "mi," }
 \new Lyrics \lyricsto "top" { \set ignoreMelismata = ##t \override LyricText.font-shape = #'italic \skip 1 And "let’s" \skip 1 \skip 1 enjoy this \skip 1 \skip 1 day \skip 1 of "rest," }
 \new Staff { \global \autoBeamOff \clef bass f2^ \> | r8\! f f f | f4. f8 | f f f f | f( f) f4\laissezVibrer }
 >>
 \new PianoStaff <<
 \new Staff { \global \repeat unfold 5 { r8 <a c' f'>[ <a c' f'>] r } }
 \new Staff { \clef bass \global \repeat unfold 5 { <f, f>8 r r <c, c> } }
 >>
>> }
