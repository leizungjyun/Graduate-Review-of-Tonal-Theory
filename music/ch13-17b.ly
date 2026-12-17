\version "2.24.4"
\include "common.ily"
\paper { indent = 0 paper-width = 442\pt }
global = { \omit Staff.TimeSignature }
\score { \new StaffGroup <<
 \new Staff { \global \clef treble f''2.\f \grace { g''16([ f'' e'']) } f''4( | a''4) d''-. f''-. \grace { c''16([ b' a']) } b'4( |
d'') f'-. a'-. <g d'>8[ g'] | << { f'8[ g' e' f'] f'[ g' d' f'] } \\ { g1 } >> |
<g e'>4-. c''-.\p e''-. r4 | R1^\markup \italic "G.P." }
 \new Staff { \global \clef treble <d' b'>1~\f | <d' b'>~ | <d' b'>2 r2 | R1*2 | R1^\markup \italic "G.P." }
 \new Staff { \global \clef alto f'1~\f | f'~ | f'2. b8([ c']) | d'4-. c'-. d'-. b-. | c'-. r4 r2 | R1^\markup \italic "G.P." }
 \new Staff { \global \clef bass g,1~\f | g,~ | g,2 r2 | R1*2 | R1^\markup \italic "G.P." }
>> }
