\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 526\pt }
global = { \key d \major \time 4/4 }
\score { \new StaffGroup <<
 \new Staff { \global R1*2 | fis''4_\markup "(espr.)" e'' d'' cis'' | b' a' b' cis'' | d''4 cis'' b' a' | g' fis' g' e' | \slurDashed d'8([ fis']) a'([ g']) fis'([ d']) fis'([ e']) | d'([ b]) d'([ a']) g'([ b']) a'([ g']) }
 \new Staff { \global R1*4 | fis''4_\markup "(espr.)" e'' d'' cis'' | b' a' b' cis'' | d''4 cis'' b' a' | g' fis' g' e' |  }
 \new Staff { \global R1*6 | fis''4_\markup "(espr.)" e'' d'' cis'' | b' a' b' cis'' |  }
 \new PianoStaff <<
 \new Staff { \global <fis' a' d''>4 <e' a' cis''> <d' fis' b'> <cis' fis' a'> | <b d' g'> <a d' fis'> << { e'2 } \\ { <b d'>4 <a cis'> } >> | <a d' fis'>4 <cis' e' a'> <b d' fis'> <cis' fis' a'> | <b d' g'> <a d' fis'> <b d' g'> <a cis' e'> | <a d' fis'>4 <cis' e' a'> <b d' fis'> <cis' fis' a'> | <b d' g'> <a d' fis'> <b d' g'> <a cis' e'> | <a d' fis'>4 <cis' e' a'> <b d' fis'> <cis' fis' a'> | <b d' g'> <a d' fis'> <b d' g'> <a cis' e'> }
 \new Staff { \clef bass \global \repeat unfold 4 { d4 a, b, fis, | g, d, g, a, | } }
 >>
>> }
