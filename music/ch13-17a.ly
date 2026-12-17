\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 397\pt }
global = { \time 4/4 }
\score { \new StaffGroup <<
 \new Staff { \global \clef treble g''2.\f \grace { a''16([ g'' fis'']) } g''4( | c'''4) e''-. g''-. \grace { d''16([ c'' b']) } c''4( |
e'') g'-. c''-. <g e'>8[ g'] | << { f'8[ g' e' f'] d'[ f' e' g'] } \\ { g1 } >> |
<g f'>4-. b'-.\p d''-. r4 | R1^\markup \italic "G.P." }
 \new Staff { \global \clef treble e'1~\f | e'~ | e'2. c'4-. | d'-. c'-. b-. c'-. | d'-. r4 r2 | R1^\markup \italic "G.P." }
 \new Staff { \global \clef alto g1~\f | g~ | g2 r2 | R1*2 | R1^\markup \italic "G.P." }
 \new Staff { \global \clef bass c1~\f | c~ | c2 r2 | R1*2 | R1^\markup \italic "G.P." }
>> }
