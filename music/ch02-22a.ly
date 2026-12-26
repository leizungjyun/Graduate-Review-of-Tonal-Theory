\version "2.24.4"
\include "common.ily"
\paper { indent = 40\pt paper-width = 350\pt }
global = { \key d \major \partial 4 }
first = \lyricmode { What -- "e’er" may vex or grieve "thee," }
second = \lyricmode { Who friend -- less will not leave "thee," }
\score { \new ChoirStaff <<
 \new Staff \with { instrumentName = "Soprano" } { \global fis'4^\p | b' a' g' fis' | e'2 fis'4\fermata }
 \addlyrics { \first } \addlyrics { \second }
 \new Staff \with { instrumentName = "Alto" } { \global d'4^\p | d' d' d'8([ e']) e'([ d']) | d'4( cis') d'\fermata }
 \addlyrics { \first } \addlyrics { \second }
 \new Staff \with { instrumentName = "Tenor" } { \clef "treble_8" \global a4^\p | g a b8( a) a4 | b( a) a\fermata }
 \addlyrics { \first } \addlyrics { \second }
 \new Staff \with { instrumentName = "Bass" } { \clef bass \global d4^\p | g fis b,8( cis) d4 | g,( a,) d\fermata }
 \addlyrics { \first } \addlyrics { \second }
>> }
