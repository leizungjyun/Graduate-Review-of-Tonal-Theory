\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 454\pt }
global = { \time 3/4 \omit Staff.TimeSignature  }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \autoBeamOff g'4 r g' | a'2 a'4 | b'4.( b'8^\prall[ a']) b' | c''2 r4 | e''4^\f e''4. e''8 | dis''4 b'2 }
 \addlyrics { Schmerz mein Herz ge -- bro -- chen ist, wohl irrt das Wald -- horn }
 \addlyrics { \override LyricText.font-shape = #'italic pain \skip 1 has \skip 1 broken my heart, the horn sounds }
 \new PianoStaff <<
 \new Staff = "high" \new Voice = "harp" { \global \change Staff = "low" \stemUp e8^([ g \change Staff = "high" c' e']) r e'8  | \change Staff = "low" \stemUp <es fis>8^([ a \change Staff = "high" c' fis']) r fis'8  | \change Staff = "low" \stemUp <d f!>8^([ b \change Staff = "high" d' g']) r g'8  | \change Staff = "low" \stemUp e8^([ g\< \change Staff = "high" c' e']) r e'8  | \stemNeutral r8\! <gis' ais' e''>[\> <gis' ais' e''> <gis' ais' e''>] r <fis' ais' e''>\! | r <fis' b' dis''>[ <fis' b' dis''> <fis' b' dis''> <fis' b' dis''> <fis' b' dis''>] }
 \new Staff = "low" \new Voice = "left" { \clef bass \global \stemDown <c, g,>8_([ c e g c']) r | <c, a,>8_([ c fis a c']) r | <c, g,>8_([ d g b d']) r | <c, g,>8_([ c e g c']) r | \stemNeutral \clef treble c'2( c''8) r | b2. }
 >>
>> }
