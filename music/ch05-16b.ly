\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 315\pt }
\score { \new Staff { \clef bass \key c \minor \omit Staff.TimeSignature \cadenzaOn
 << { \stemDown <b, d f>1 <b, d f> } \\ { \omit Stem \stemUp g4 s2. as4 s2. } >> \bar "||"
 << { <d f b>1 <d f b> } \\ { \omit Stem g4 s2. as4 s2. } >> \bar "||"
 << { <f b d'>1 <f b d'> } \\ { \omit Stem g4 s2. as4 s2. } >> \bar "||"
 << { <b d' f'>1 } \\ { \omit Stem as4 s2. } >> \bar "||" <g, b, d f>1 \bar "||"
} }
