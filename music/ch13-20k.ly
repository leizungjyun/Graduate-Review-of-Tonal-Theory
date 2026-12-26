\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 450\pt }
global = { \key e \major \time 3/4 \omit Staff.TimeSignature  }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \autoBeamOff <cis'' eis''>2 r4 | r r e''!^\f | e''8.^^ gis'16 gis'8 gis' fis' fis' |
dis'!8 r b'4.^^ b'8 | b'4 b'4.^^^\markup \italic "ritard." b'8 | b'8. e'!16 gis'4 fis' }
 \addlyrics { kalt, kennst nim -- mer -- mehr aus die -- sem Wald, nim -- mer -- mehr, nim -- mer -- mehr aus die -- sem }
 \addlyrics { \override LyricText.font-shape = #'italic \skip 1 you will \skip 1 never leave \skip 1 this forest. }
 \new PianoStaff <<
 \new Staff { \global r8 <gis' cis'' eis''>[\< <gis' cis'' eis''> <gis' cis'' eis''> <gis' cis'' eis''> <gis' cis'' eis''>]\! |
<fisis' cis'' e''!>8-> r <fisis' cis'' e''>-> r <fisis' cis'' e''>-> r |
<gis' b' e''>8 r <b e' gis'>\< r <b dis'! fis'> r |
<b dis'! e'!>8\! r <dis' e' b'>4. <dis' e' b'>8 |
<dis'! fis' b'> r <b dis' fis' b'>4.^^\f <b e'! gis'! b'>8 |
<cis' e' b'>8.[\sf <cis' e'>16] <b dis' gis'>4 <a dis' fis'> }
 \new Staff { \clef bass \global \clef treble cis'2. | \clef bass <ais, e cis'>8-> r <ais, e cis'>-> r <ais, e cis'>-> r |
<b, e b>8 r <b,, b,> r <a,,! a,!> r |
<gis,, gis,> r <gis b>4. <g! b>8 |
<fis a b> r <a,, a,>4.^^ <gis,,! gis,!>8 |
<fis,, fis,>8.[ <a,, a,>16] <b,, b,>4 <b,, b,> }
 >>
>> }
