\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 456\pt }
global = { \time 3/4 \omit Staff.TimeSignature  }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \autoBeamOff c''!4.( c''8^\prall[ b']) c'' | cis''4 r r8 cis'' | cis''4( c''!) r8 b' | b'4( a'4.) g'8 | fis'4. fis'8 fis' fis' | fis'4 r r \key e \major s16  }
 \addlyrics { her und hin, o flieh’, o flieh’ du weisst nicht, wer ich bin. }
 \addlyrics { \override LyricText.font-shape = #'italic here and there Oh flee! You do not know who \skip 1 I am }
 \new PianoStaff <<
 \new Staff { \global r8 <e' gis' d''!>[\> <e' gis' d''> <e' gis' d''>] r <e' gis' d''>\! |
r <e' a' cis''>[ <e' a' cis''> <e' a' cis''> <e' a' cis''> <e' a' cis''>] |
r <e' a' cis''>[\< <e' a' c''!> <e' a' c''>] r <e' b'>\! |
r <e' b'> r <e' a'> r <e' g'> |
r <c' dis' fis'>[\> <c' dis' fis'> <c' dis' fis'> <c' dis' fis'> <c' dis' fis'>]\! |
r <b dis' fis'>[ <b dis' fis'> <b dis' fis'>( <b e'> <a dis' fis'>)] \key e \major s16  }
 \new Staff { \clef bass \global \clef treble bes2( bes'8) r | a2. | \clef bass <a, a>2( <g,! g!>4) |
<d b>4( <c a> <b, g>) | <a, a>2 <b,, a,>4 | << { b,4.( a,8[ gis, fis,]) } \\ { c,2. } >> \key e \major s16  }
 >>
>> }
