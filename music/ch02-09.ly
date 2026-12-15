\version "2.24.4"
\include "common.ily"
\paper { paper-width = 214\pt }
global = { \omit Staff.TimeSignature \cadenzaOn }
upper = \absolute { <e' g' c''>1 <c' g' c''> <e' g' c''> }
lower = \absolute { c1 e g }
\include "piano.ily"
