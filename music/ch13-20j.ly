\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 454\pt }
global = { \key e \major \time 3/4 \omit Staff.TimeSignature  }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \autoBeamOff b'2 b'4^\< | cis''2 cis''4 | dis''4 dis'' \grace { e''16([ dis'']) } cis''8. dis''16\! |
e''2 r8 e'' | <e'' gis''>2 <e'' gis''>4 | <dis'' fisis''>2 r8 <dis'' e''> | <d''! fis''!>2( \grace { <e'' gis''>16[ <d'' fis''>] } <cis'' eis''>8) <d'' fis''> }
 \addlyrics { Stein schaut still mein Schloss tief in den Rhein; es ist schon spät, es ist schon }
 \addlyrics { \override LyricText.font-shape = #'italic my castle \skip 1 silently gazes deep into the Rhine. \skip 1 "It is" late, "it is" cold, }
 \new PianoStaff <<
 \new Staff { \global gis8([ b e' gis']) r gis' | a8([ cis' e' a']) r a' | b8([ dis' fis' b']) r b' | gis8([\< b e' gis']) r gis'\! |
r8 <b' d''! gis''>[\> <b' d'' gis''> <b' d'' gis''>] r <ais' cisis'' gis''>\! |
r <ais' dis'' fisis''>[ <ais' dis'' fisis''> <ais' dis'' fisis''> <ais' dis'' fisis''> <ais' dis'' fisis''>] |
r <gis' bis' fis''!>[\> <gis' bis' fis''> <gis' bis' fis''>] r <gis' bis' fis''>\! }
 \new Staff { \clef bass \global <e, b,>8([ e gis b e']) r | <e, cis>8([ e a cis' e']) r | <e, b,>8([ fis a dis' fis']) r | <e, b,>8([ e gis b e']) r | \clef treble e'2( e''8) r | dis'!2. | d'!2( d''!8) r }
 >>
>> }
