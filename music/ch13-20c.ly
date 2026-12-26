\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 449\pt }
global = { \key e \major \time 3/4 \omit Staff.TimeSignature  }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \autoBeamOff \omit TupletBracket \override TupletNumber.direction = #UP dis''4 r8 ais' \tuplet 3/2 { bis'([ ais']) bis' } | cis''4 r8 gis' \grace b'!8 \tuplet 3/2 { ais'8([ gis']) ais' } | b'4 r b'^\f | e''8.-> b'16 gis'8 gis' fis'16([ e']) r16 fis' \key c \major s16 }
 \addlyrics { Wald? Der Wald ist lang, du bist al -- lein. du schö -- ne "Braut," ich führ’ dich }
 \addlyrics { \override LyricText.font-shape = #'italic forest? The forest is huge, you are a -- lone, beautiful \skip 1 bride, "I will" lead you }
 \new PianoStaff <<
 \new Staff { \global r8\< <dis' fis' ais'>[ <dis' fis' ais'> <dis' fis' ais'>] r <dis' fis' gis' bis'> |
r <e'! gis' cis''>[ <e' gis' cis''> <e' gis' cis''>] r <e' fis' ais'>\! |
r <dis' fis' b'>[ <dis' fis' b'> <dis' fis' b'>] r <dis' fis' b'>\f |
<e' gis' b'>8.->[ <b e' gis'>16] <b e'>8 r <a dis' fis'> r \key c \major s16 }
 \new Staff { \clef bass \global <dis,, dis,>2 \grace fisis,,8( <gis,, gis,>4) | \grace b,,8( <cis, cis>2) \grace fis,8( <fis, fis>4) | << { s8 r8 \grace { gis16[ a! b] } a2\startTrillSpan\sf s1*0\stopTrillSpan } \\ { <b, b>8 s8 s4. gis16[ a] } >> | << { gis8.[ e16] b,8 r b, r } \\ { b,4 s4 b,,4 } >> \key c \major s16 }
 >>
>> }
