\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 355\pt }
global = { \key d \major \omit Staff.TimeSignature }
\score { \new PianoStaff <<
 \new Staff << \new Voice = "s" { \global \voiceOne
  d''2 a'4 a' | b'2 fis' | g'4 e' e'4. d'8 | d'1 \bar "||" d'2 d' \bar "|." }
  \new Voice { \voiceTwo d'2 d'4 d' | d'2 d'4( c') | b b cis'4. d'8 | s1 | b2 a }
 >>
 \new Lyrics \lyricsto "s" { God in three Per -- "sons," bless -- ed Tri -- ni -- "ty." }
 \new Lyrics \lyricsto "s" { Which "wert," and "art," and ev -- er -- more shalt "be." }
 \new Lyrics \lyricsto "s" { Per -- fect in "power," in "love," and pu -- ri -- "ty." A -- men }
 \new Staff { \clef bass \global << { fis4( g) a c' | b2 a | g4 g g4. fis8 | fis1 | g2 fis } \\ { b,2 fis,4 fis, | g,2 d | g,4 g, a,4. d8 | d1 | g,2 d } >> }
>> }
