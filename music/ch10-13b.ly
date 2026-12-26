\version "2.24.4"
\include "common.ily"
\paper { indent = 31\pt paper-width = 468\pt }
global = { \key e \minor \time 2/4 }
\score { <<
 \new Staff \with { instrumentName = "Voice" } { \global R2*3 R2\fermata | b'4^\p c''16([ a'8.]) | a'4 b'16([ g'8.]) | g'8 fis'4 }
 \addlyrics { Se tu "m’a" -- "mi," se tu }
 \addlyrics { \override LyricText.font-shape = #'italic If thou "lov’st" "me," and "sigh –" }
 \new PianoStaff \with { instrumentName = "Piano" } <<
 \new Staff { \global \repeat unfold 2 { b'4 c''16([ a'8.]) } | r8 <b dis' fis'> r <b e' b'> | r <a b dis'> r <g b e'>\fermata | r\p <e b e'> r <fis c' e'> | r <fis b dis'> r <e g e'> | r <fis c' e'> r8 }
 \new Staff { \global \clef bass
 << { \repeat unfold 2 { r8 <g b> r <e b> } } \\ { e4^\mf c e c } >> |
 a,8.([ c16] g,8.[ a,16] | fis,8.[ g,16] e,4)\fermata | g,( a, | b, c) | a,_( b,4) }
 >>
>> }
