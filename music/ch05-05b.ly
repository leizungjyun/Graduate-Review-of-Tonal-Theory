\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 225\pt }
global = { \key c \minor \omit Staff.TimeSignature }
turnA = { es'16[ g' es' g'] }
turnB = { d'16[ g' d' g'] }
\score { \new StaffGroup <<
 \new Staff { \global \turnA \turnA \turnB \turnB | \turnA \turnA }
 \new Staff { \global es'4 r g'8[ g' g' g'] | g'[ c'] r4 }
 \new Staff { \clef alto \global \repeat unfold 3 { g'8[ g' g' g'] } }
 \new Staff { \clef bass \global es8[ es es es] b,[ b, b, b,] | c[ c c c] }
>> }
