\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 201\pt }
global = { \omit Staff.TimeSignature \cadenzaOn  }
upper = \absolute { \stemUp <c' as'>2 \bar "||" <c' as'!>~ <c' as'> \bar "||"
 <c'~ as'!> <c' g'> \bar "||" <c' as'!> <ces' g'> \bar "||" }
lower = \absolute { s2 f2 as c~ c es~ es }
\include "piano.ily"
