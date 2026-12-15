\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 180\pt }
global = { \key d \major \omit Staff.TimeSignature }
\score { \new PianoStaff <<
 \new Staff { \global << { a'4 b' a'2 | b'4 cis'' d''2 } \\ { fis'2 fis' | fis'( g'4) fis' } >> \bar "||" }
 \new Staff { \clef bass \global << { d'2 d'4 e' | e'2 a } \\ { d2 g, | e, d, } >> }
>> }
