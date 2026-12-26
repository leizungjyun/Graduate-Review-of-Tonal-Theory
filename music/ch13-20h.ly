\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 454\pt }
global = { \key e \major \time 3/4 \omit Staff.TimeSignature  }
\layout { \context { \Lyrics \override LyricText.font-size = #0 \override LyricSpace.minimum-distance = #0.4 } }
\score { <<
 \new Staff { \global \autoBeamOff cis''4.( b'8[ e']) gis' | gis'4(^\markup \italic "ritard." fis') r8 fis'^\f | g'!8^\markup \bold "Im tempo" g' g'4^\< a'\! |
b'8. c''!16 d''!4. d''8^\f | d''!8. g'!16 g'8 g' \tuplet 3/2 { a'8([^\markup \italic "ritard." g']) a' } | b'2^\markup \bold "Im tempo" r4 }
 \addlyrics { jun -- ge Leib, jetzt kenn’ ich dich, Gott steh mir bei, du bist die He -- xe Lo -- re -- lei! }
 \addlyrics { \override LyricText.font-shape = #'italic young body \skip 1 Now I know who "you are—God" save "me!" \skip 1 You \skip 1 are the witch, "Lorelei!" }
 \new PianoStaff <<
 \new Staff { \global <a' cis''>4 <gis' b'>8([ <e' gis'> <gis e'>) <e' gis'>] | <e' gis'>4(\< <dis' fis'>8[ <a cis'> <dis' fis'>)\! <a dis' fis'>-.]\f | <g! e' g'!>4-. r <a fis' a'>8-. r | <b g'! b'>8-. r <g' b'>8.[ <a' c''!>16] <b' d''!>4->~ | <b' d''> <e' g'!> << { <fis' a'>4 } \\ { d'!8[ <c'! e'>] } >> | << { b'8 b'[\> b' b' b' b']\! } \\ { <b dis'>8 b[ b b b b] } >> }
 \new Staff { \clef bass \global << { b,4 b,2~ | b,4 b,4. b,8 } \\ { e,2. b,,2 r8 b,,8 } >> | <e, b,>4-. r <d,,! d,!>8-. r | <g,,! g,!>8-. r <gis b>8.[ <a c'!>16] <b d'!>4~ | <b d'> <e g!> <d fis a>8[ <c! e>] | <b, fis b>8 r r4 r }
 >>
>> }
