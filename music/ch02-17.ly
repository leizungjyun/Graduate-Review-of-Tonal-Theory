\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 178\pt }
global = { \key bes \major }
\score { \new PianoStaff <<
 \new Staff { \global << { d''4 c'' bes'( bes'8) a' | bes'1 } \\ { f'4 f' f' f' | f'1 } >> \bar "||" }
 \new Staff { \clef bass \global << { bes4 a bes c' | d'1 } \\ { bes,4 c d f | bes,1 } >> }
>> }
