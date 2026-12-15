\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 294\pt }
global = { \key g \major }
\score { \new PianoStaff <<
 \new Staff { \global << { d''4 c'' b' c'' | b' c'' d'' a' | g'1 } \\ { b'4 a' g' a' | g' fis' g' fis' | g'1 } >> \bar "||" }
 \new Staff { \clef bass \global << { g'4 fis' d' d' | d' d' d' d' | d'1 } \\ { g4 d g fis | g a b c' | b1 } >> }
>> }
