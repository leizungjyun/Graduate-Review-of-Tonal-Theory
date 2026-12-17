\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 456\pt }
global = { \key e \major \time 3/4 \omit Staff.TimeSignature  }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \autoBeamOff R2. | r4 r r8 b'^\p | b'2 b'4 | cis''2 r8 cis'' | dis''4.(^\< dis''8^\prall[ cis'']) dis''\! | e''4 r8 b' b' b' }
 \addlyrics { Du kennst mich wohl, du kennst mich wohl, von ho -- hem }
 \addlyrics { \override LyricText.font-shape = #'italic Indeed you know "me—from" "rock’s" height }
 \new PianoStaff <<
 \new Staff { \global gis!8([\p b e' gis'!]) r gis'! | gis8([ b e' gis']) r gis' | gis8([ b e' gis']) r gis' | a8([ cis' e' a']) r a' | b8([ dis' fis' b']) r b' | gis8([ b e' gis']) r gis' }
 \new Staff { \clef bass \global <e, b,>8([\sustainOn e gis! b e']) r | <e, b,>8([ e gis b e']) r | <e, b,>8([ e gis b e']) r | <e, cis>8([ e a cis' e']) r | <e, b,>8([ fis a dis' fis']) r | <e, b,>8([ e gis b e']) r }
 >>
>> }
