\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 365\pt }
global = { \key g \major \time 3/4 \omit Staff.TimeSignature }
\score { <<
 \new Staff { \global d'4( bes' a') | g' d'4.( es'16[ f'!]) | es'8[ g''( f''! es'' d'' cis'')] | d''[ d'\f fis'! a'] c''[ fis''!] }
 \new PianoStaff <<
 \new Staff { \global << { g'4 <bes d'> <a d'> } \\ { d'8[ bes] s2 } >> | <g c'>4 <f! g d'>2 | <g es'>4 <g d'> <g cis'> | <fis d'>2 r4 }
 \new Staff { \global \clef bass bes,8[ g,] g[ g f! f] | es[ es] b,![ b, b, b,] | c[ c d d es es] | d4 d, r }
 >> >> }
